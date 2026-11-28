# frozen_string_literal: true
require "test_helper"

# Fields whose objects are hashes, or whose resolvers filter what they return, checked on both engines
class ExecutionNextRemainingFieldsTest < ActiveSupport::TestCase
  include ExecutionEngineComparisonHelper

  let(:convention) { create(:convention) }
  let(:event) { create(:event, convention:) }
  let(:the_run) { create(:run, event:) }
  let(:attendee) { create(:user_con_profile, convention:, birth_date: Date.new(1990, 1, 2)) }
  let(:team_member) { create(:user_con_profile, convention:) }
  let(:admin) { create(:user_con_profile, convention:, user: create(:site_admin)) }

  before do
    create(:team_member, event:, user_con_profile: team_member)
    create(:signup, run: the_run, user_con_profile: attendee)
  end

  def context_for(profile)
    viewer = profile && UserConProfile.find(profile.id)
    ActiveSupport::TestCase::TestGraphqlContext.new(
      convention: Convention.find(convention.id),
      user_con_profile: viewer,
      current_user: viewer&.user,
      pundit_user: AuthorizationInfo.cast(viewer&.user)
    )
  end

  def data_for(query, viewer, variables = {})
    assert_schema_engines_agree(query, variables:) { context_for(viewer) }
  end

  it "reads the reports, which are built from hashes" do
    ticket_type = create(:paid_ticket_type, convention:)
    create(:ticket, ticket_type:, user_con_profile: attendee)
    product = create(:product, convention:)
    order = create(:order, user_con_profile: attendee, status: "paid")
    create(:order_entry, order:, product:, quantity: 2)

    data = data_for(<<~GRAPHQL, admin)
      {
        convention: conventionByRequestHost {
          signup_counts_by_state { state count }
          products { order_quantities_by_status { status quantity } }
          reports {
            events_by_choice { event { id } choice_counts { choice state count } }
            sales_count_by_product_and_payment_amount { product { id } status count payment_amount { fractional } }
            event_provided_tickets { provided_by_event { id } tickets { id } }
            new_and_returning_attendees { organization_attendance_counts { user_id } }
          }
        }
        notificationEvents { key category allowed_condition_types allowed_dynamic_destinations }
      }
    GRAPHQL

    sales = data.dig("convention", "reports", "sales_count_by_product_and_payment_amount")
    assert_equal [2], sales.pluck("count")
    assert_equal ["confirmed"], data.dig("convention", "signup_counts_by_state").pluck("state")
    assert_not_empty data["notificationEvents"]
  end

  # Being on the team of an event someone signed up for lets you read their personal information, but not birth date
  it "applies the birth date's own permission" do
    query = "query($id: ID!) { convention: conventionByRequestHost { user_con_profile(id: $id) { birth_date city } } }"
    variables = { "id" => attendee.id.to_s }
    assert Pundit.policy(AuthorizationInfo.cast(team_member.user), attendee).read_personal_info?

    as_team_member = data_for(query, team_member, variables).dig("convention", "user_con_profile")
    as_self = data_for(query, attendee, variables).dig("convention", "user_con_profile")

    assert_nil as_team_member["birth_date"]
    assert_not_nil as_self["birth_date"]
  end

  it "agrees on a profile's other computed fields" do
    query = <<~GRAPHQL
      query($id: ID!) {
        convention: conventionByRequestHost {
          user_con_profile(id: $id) {
            bio_html
            site_admin
            order_summary
            team_members { id }
            staff_positions { id }
          }
        }
      }
    GRAPHQL

    [attendee, team_member, admin].each { |viewer| data_for(query, viewer, { "id" => team_member.id.to_s }) }
  end

  it "only shows a signup change's bucket to those allowed to see it" do
    policy =
      RegistrationPolicy.build_from_hash(
        buckets: [{ key: "secret", name: "Secret", slots_limited: false, expose_attendees: false }]
      )
    secret_run = create(:run, event: create(:event, convention:, registration_policy: policy))
    bucket = secret_run.registration_policy.buckets.first
    signup = create(:signup, run: secret_run, bucket:, requested_bucket: bucket)
    signup.log_signup_change!(action: "self_service_signup")

    data = data_for(<<~GRAPHQL, admin, {})
        {
          convention: conventionByRequestHost {
            signup_changes_paginated(filters: {}) {
              entries { bucket { key } bucket_name bucket_key signup { id } }
            }
          }
        }
      GRAPHQL

    assert_includes data.dig("convention", "signup_changes_paginated", "entries").pluck("bucket_key"), "secret"
  end

  it "agrees on ticket types, layouts and the user's proposals" do
    create(:free_ticket_type, convention:)
    create(:cms_layout, parent: convention, content: "{{ content_for_layout }}")
    create(:event_proposal, convention:, owner: attendee)

    data_for(<<~GRAPHQL, admin, { "id" => attendee.id.to_s })
      query($id: ID!) {
        convention: conventionByRequestHost {
          ticket_types { parent { __typename } }
          event_categories { id }
          user_con_profile(id: $id) { user { event_proposals { id } } }
        }
      }
    GRAPHQL
  end
end
