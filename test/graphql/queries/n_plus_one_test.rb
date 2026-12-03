# frozen_string_literal: true
require "test_helper"
require_relative "../../policies/convention_permissions_test_helper"

# Pages that used to run queries once per row (reported by Sentry as N+1s)
class NPlusOneQueriesTest < ActiveSupport::TestCase
  include ConventionPermissionsTestHelper

  let(:convention) { create(:convention) }
  let(:attendees) { create_list(:user_con_profile, 4, convention:) }
  let(:staff) do
    permissions = %w[read_orders read_user_con_profiles read_user_con_profile_email read_signup_details update_products]
    user = create_user_with_permissions_in_convention(permissions, convention)
    UserConProfile.find_by!(convention:, user:)
  end

  # A lookup of one record's rows, as opposed to the batched "IN (...)" form
  def one_record_lookup(table, column = "id")
    /FROM "#{table}".*WHERE.*"#{column}" = \$1/m
  end

  def execute_counting(pattern, query, **)
    viewer = UserConProfile.find(staff.id)
    result = nil
    count = count_queries(pattern) { result = execute_graphql_query(query, user_con_profile: viewer, **) }
    [count, result["data"]["conventionByRequestHost"]]
  end

  it "loads the buyers and coupons of a page of orders in batches" do
    coupon = create(:coupon, convention:, fixed_amount: Money.new(500, "USD"))
    product = create(:product, convention:)
    attendees.each do |user_con_profile|
      order = create(:order, user_con_profile:, status: "paid")
      create(:order_entry, order:, product:, quantity: 1, price_per_item: Money.new(2000, "USD"))
      CouponApplication.create!(order:, coupon:)
    end

    count, data =
      execute_counting(
        Regexp.union(
          one_record_lookup("coupon_applications", "order_id"),
          one_record_lookup("user_con_profiles"),
          one_record_lookup("team_members", "user_con_profile_id")
        ),
        <<~GRAPHQL
      {
        conventionByRequestHost {
          orders_paginated {
            entries {
              user_con_profile { id }
              coupon_applications { coupon { code } discount { fractional } }
              total_price { fractional }
            }
          }
        }
      }
    GRAPHQL
      )

    totals = data["orders_paginated"]["entries"].map { |entry| entry["total_price"]["fractional"] }
    assert_equal [1500] * 4, totals
    # The one remaining lookup of a user_con_profile is the viewer's own, if it happens at all
    assert_operator count, :<=, 1
  end

  it "doesn't check whether each person in the attendee list can have a bio" do
    attendees

    count, data =
      execute_counting(
        Regexp.union(
          one_record_lookup("team_members", "user_con_profile_id"),
          one_record_lookup("staff_positions_user_con_profiles", "user_con_profile_id")
        ),
        "{ conventionByRequestHost { user_con_profiles_paginated { entries { id email } } } }"
      )

    assert_equal 5, data["user_con_profiles_paginated"]["entries"].size
    assert_equal 0, count
  end

  it "loads what's needed to authorize a person's signups in batches" do
    person = attendees.first
    4.times { create(:signup, user_con_profile: person, run: create(:run, event: create(:event, convention:))) }

    query = <<~GRAPHQL
      query($id: ID!) {
        conventionByRequestHost { user_con_profile(id: $id) { signups { id run { id event { id } } } } }
      }
    GRAPHQL
    pattern = Regexp.union(one_record_lookup("runs"), one_record_lookup("events"))
    count, data = execute_counting(pattern, query, variables: { id: person.id.to_s })

    assert_equal 4, data["user_con_profile"]["signups"].size
    assert_equal 0, count
  end

  it "loads the tickets in a page of orders in batches for a viewer without read_orders" do
    ticket_type = create(:paid_ticket_type, convention:)
    product = create(:product, convention:)
    attendees.each do |user_con_profile|
      order = create(:order, user_con_profile:, status: "paid")
      order_entry = create(:order_entry, order:, product:, quantity: 1)
      create(:ticket, ticket_type:, user_con_profile:, order_entry:)
    end
    viewer = create(:user_con_profile, convention:, user: create(:site_admin))
    viewer = UserConProfile.find(viewer.id)

    result = nil
    count =
      count_queries(Regexp.union(one_record_lookup("tickets", "order_id"), one_record_lookup("user_con_profiles"))) do
        query = "{ conventionByRequestHost { orders_paginated { entries { user_con_profile { id } } } } }"
        result = execute_graphql_query(query, user_con_profile: viewer)
      end

    assert_equal 4, result["data"]["conventionByRequestHost"]["orders_paginated"]["entries"].size
    assert_operator count, :<=, 1
  end

  it "loads the buckets with pending signups for a list of events in batches" do
    events = create_list(:event, 4, convention:)
    events.each do |event|
      run = create(:run, event:)
      create(:signup, run:, requested_bucket: event.registration_policy.buckets.first)
    end
    viewer = UserConProfile.find(create(:user_con_profile, convention:, user: create(:site_admin)).id)

    result = nil
    count =
      count_queries(/FROM "(signups|signup_requests|signup_ranked_choices)".*"requested_bucket_id"/m) do
        query = "{ conventionByRequestHost { events { id bucket_ids_with_pending_signups_or_requests } } }"
        result = execute_graphql_query(query, user_con_profile: viewer)
      end

    data = result["data"]["conventionByRequestHost"]["events"]
    expected = events.to_h { |event| [event.id.to_s, [event.registration_policy.buckets.first.id.to_s]] }
    assert_equal(expected, data.to_h { |event| [event["id"], event["bucket_ids_with_pending_signups_or_requests"]] })
    assert_equal 3, count
  end

  it "loads the people in the report of event-provided tickets in batches" do
    event = create(:event, convention:)
    ticket_type = create(:free_ticket_type, convention:)
    attendees.each { |user_con_profile| create(:ticket, ticket_type:, user_con_profile:, provided_by_event: event) }
    viewer = UserConProfile.find(create(:user_con_profile, convention:, user: create(:site_admin)).id)

    result = nil
    count =
      count_queries(
        Regexp.union(one_record_lookup("user_con_profiles"), one_record_lookup("team_members", "user_con_profile_id"))
      ) { result = execute_graphql_query(<<~GRAPHQL, user_con_profile: viewer) }
          {
            conventionByRequestHost {
              reports {
                event_provided_tickets {
                  provided_by_event { id title }
                  tickets { id user_con_profile { id name_inverted } ticket_type { id description } }
                }
              }
            }
          }
        GRAPHQL

    tickets = result["data"]["conventionByRequestHost"]["reports"]["event_provided_tickets"].sole["tickets"]
    assert_equal attendees.map { |profile| profile.id.to_s }.sort, tickets.map { |t| t["user_con_profile"]["id"] }.sort
    assert_equal 0, count
  end

  it "loads a person's own order history in batches" do
    buyer = attendees.first
    product = create(:product, convention:)
    4.times do
      order = create(:order, user_con_profile: buyer, status: "paid")
      create(:order_entry, order:, product:, quantity: 1, price_per_item: Money.new(2000, "USD"))
      # A different coupon each time, so that loading them one by one would show
      CouponApplication.create!(order:, coupon: create(:coupon, convention:, percent_discount: 10, fixed_amount: nil))
    end

    result = nil
    viewer = UserConProfile.find(buyer.id)
    count =
      count_queries(
        Regexp.union(
          one_record_lookup("order_entries", "order_id"),
          one_record_lookup("coupon_applications", "order_id"),
          /FROM "tickets" INNER JOIN "order_entries".*"order_id" = \$1/m,
          one_record_lookup("coupons")
        )
      ) { result = execute_graphql_query(<<~GRAPHQL, user_con_profile: viewer) }
          {
            conventionByRequestHost {
              my_profile {
                orders {
                  id
                  total_price { fractional }
                  payment_amount { fractional }
                  coupon_applications { id discount { fractional } coupon { code } }
                  order_entries { id price { fractional } product { id name } product_variant { id name } }
                }
              }
            }
          }
        GRAPHQL

    orders = result["data"]["conventionByRequestHost"]["my_profile"]["orders"]
    assert_equal([1800] * 4, orders.map { |order| order["total_price"]["fractional"] })
    assert_equal 0, count
  end

  %w[staff_positions staff_positions_by_name].each do |accessor|
    it "loads the people in a page template's #{accessor} in batches" do
      attendees.each_with_index do |user_con_profile, index|
        create(
          :staff_position,
          convention:,
          name: "Position #{index}",
          visible: true,
          user_con_profiles: [user_con_profile]
        )
      end
      drop = ConventionDrop.new(Convention.find(convention.id))
      positions = -> { accessor == "staff_positions" ? drop.staff_positions : drop.staff_positions_by_name.values }

      emails = nil
      count =
        count_queries(
          Regexp.union(
            one_record_lookup("staff_positions_user_con_profiles", "staff_position_id"),
            one_record_lookup("users")
          )
        ) { emails = positions.call.flat_map { |position| position.user_con_profiles.map(&:email) } }

      assert_equal attendees.map(&:email).sort, emails.sort
      assert_equal 0, count
    end
  end
end
