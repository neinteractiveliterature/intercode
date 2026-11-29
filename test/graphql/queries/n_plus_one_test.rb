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
end
