# frozen_string_literal: true
require "test_helper"

class Mutations::CreateRankedChoiceUserConstraintTest < ActiveSupport::TestCase
  MUTATION = <<~GRAPHQL
    mutation($userConProfileId: ID) {
      createRankedChoiceUserConstraint(
        input: { userConProfileId: $userConProfileId, rankedChoiceUserConstraint: { maximumSignups: 3 } }
      ) {
        ranked_choice_user_constraint { maximum_signups }
      }
    }
  GRAPHQL

  let(:convention) { create(:convention, signup_automation_mode: "ranked_choice") }
  let(:attendee) { create(:user_con_profile, convention:) }

  def create_constraint(variables: {}, context_attrs: {})
    execute_graphql_query(MUTATION, user_con_profile: attendee, variables:, context_attrs:)
  end

  def signed_out
    { current_user: nil, user_con_profile: nil, pundit_user: AuthorizationInfo.cast(nil) }
  end

  it "creates a constraint on the current profile when none is named" do
    result = create_constraint

    assert_nil result["errors"]
    assert_equal [3], attendee.ranked_choice_user_constraints.pluck(:maximum_signups)
  end

  def assert_refused(message, context_attrs:)
    assert_no_difference -> { RankedChoiceUserConstraint.count } do
      error = assert_raises(GraphqlTestExecutionError) { create_constraint(context_attrs:) }
      assert_equal message, error.message
    end
  end

  it "refuses someone who isn't signed in and names no profile" do
    assert_refused "Not logged in", context_attrs: signed_out
  end

  it "refuses a signed-in user who has no profile here and names none" do
    assert_refused "Unauthorized mutation", context_attrs: { user_con_profile: nil }
  end
end
