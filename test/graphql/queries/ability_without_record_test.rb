# frozen_string_literal: true
require "test_helper"

# Permission checks about one record, asked without a record to check
class AbilityWithoutRecordQueryTest < ActiveSupport::TestCase
  let(:attendee) { create(:user_con_profile) }
  let(:signed_out) { { current_user: nil, user_con_profile: nil, pundit_user: AuthorizationInfo.cast(nil) } }

  # Every currentAbility field that looks up its record through Sources::ModelPermission
  FIELDS = %w[
    can_become_user_con_profile
    can_delete_event
    can_delete_event_proposal
    can_delete_ticket
    can_delete_user_con_profile
    can_force_confirm_signup
    can_read_admin_notes_on_event_proposal
    can_update_admin_notes_on_event_proposal
    can_update_bucket_signup
    can_update_counted_signup
    can_update_event
    can_update_event_proposal
    can_update_signup
    can_update_ticket
    can_update_user_con_profile
    can_withdraw_all_user_con_profile_signups
  ].freeze

  def abilities(selections, context_attrs: {})
    result = execute_graphql_query("{ currentAbility { #{selections} } }", user_con_profile: attendee, context_attrs:)
    result["data"]["currentAbility"]
  end

  it "says no when no record is named" do
    assert_equal FIELDS.index_with(false), abilities(FIELDS.join(" "))
  end

  it "says no to someone who isn't signed in" do
    assert_equal FIELDS.index_with(false), abilities(FIELDS.join(" "), context_attrs: signed_out)
  end

  it "says no when the named record doesn't exist" do
    selections = "missing: can_become_user_con_profile(userConProfileId: 0) other: can_update_event(eventId: 0)"

    assert_equal({ "missing" => false, "other" => false }, abilities(selections))
  end
end
