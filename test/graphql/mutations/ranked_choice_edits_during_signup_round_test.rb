# frozen_string_literal: true
require "test_helper"

class Mutations::RankedChoiceEditsDuringSignupRoundTest < ActiveSupport::TestCase
  REFUSAL = /currently processing ranked choice signups/

  EDITS = {
    "createSignupRankedChoice" => -> { { "targetRunId" => other_run.id.to_s } },
    "deleteSignupRankedChoice" => -> { { "id" => choice.id.to_s } },
    "updateSignupRankedChoicePriority" => -> { { "id" => choice.id.to_s, "priority" => 2 } },
    "setSignupRankedChoicePrioritizeWaitlist" => -> { { "id" => choice.id.to_s, "prioritizeWaitlist" => true } },
    "createRankedChoiceUserConstraint" => -> { { "rankedChoiceUserConstraint" => { "maximumSignups" => 2 } } },
    "updateRankedChoiceUserConstraint" => -> do
      { "id" => constraint.id.to_s, "rankedChoiceUserConstraint" => { "maximumSignups" => 3 } }
    end,
    "deleteRankedChoiceUserConstraint" => -> { { "id" => constraint.id.to_s } },
    "updateUserConProfile" => -> do
      { "id" => attendee.id.to_s, "userConProfile" => { "ranked_choice_fallback_action" => "NONE" } }
    end
  }.freeze

  MUTATIONS = {
    "createSignupRankedChoice" => <<~GRAPHQL,
      mutation TestCreateChoice($targetRunId: ID!) {
        createSignupRankedChoice(input: { targetRunId: $targetRunId }) { signup_ranked_choice { id } }
      }
    GRAPHQL
    "deleteSignupRankedChoice" => <<~GRAPHQL,
      mutation TestDeleteChoice($id: ID!) {
        deleteSignupRankedChoice(input: { id: $id }) { signup_ranked_choice { id } }
      }
    GRAPHQL
    "updateSignupRankedChoicePriority" => <<~GRAPHQL,
      mutation TestReprioritizeChoice($id: ID!, $priority: Int!) {
        updateSignupRankedChoicePriority(input: { id: $id, priority: $priority }) { signup_ranked_choice { id } }
      }
    GRAPHQL
    "setSignupRankedChoicePrioritizeWaitlist" => <<~GRAPHQL,
      mutation TestPrioritizeWaitlist($id: ID!, $prioritizeWaitlist: Boolean!) {
        setSignupRankedChoicePrioritzeWaitlist(input: { id: $id, prioritizeWaitlist: $prioritizeWaitlist }) {
          signup_ranked_choice { id }
        }
      }
    GRAPHQL
    "createRankedChoiceUserConstraint" => <<~GRAPHQL,
      mutation TestCreateConstraint($rankedChoiceUserConstraint: RankedChoiceUserConstraintInput!) {
        createRankedChoiceUserConstraint(input: { rankedChoiceUserConstraint: $rankedChoiceUserConstraint }) {
          ranked_choice_user_constraint { id }
        }
      }
    GRAPHQL
    "updateRankedChoiceUserConstraint" => <<~GRAPHQL,
      mutation TestUpdateConstraint($id: ID!, $rankedChoiceUserConstraint: RankedChoiceUserConstraintInput!) {
        updateRankedChoiceUserConstraint(input: { id: $id, rankedChoiceUserConstraint: $rankedChoiceUserConstraint }) {
          ranked_choice_user_constraint { id }
        }
      }
    GRAPHQL
    "deleteRankedChoiceUserConstraint" => <<~GRAPHQL,
      mutation TestDeleteConstraint($id: ID!) {
        deleteRankedChoiceUserConstraint(input: { id: $id }) { ranked_choice_user_constraint { id } }
      }
    GRAPHQL
    "updateUserConProfile" => <<~GRAPHQL
      mutation TestUpdateProfile($id: ID!, $userConProfile: UserConProfileInput!) {
        updateUserConProfile(input: { id: $id, user_con_profile: $userConProfile }) { user_con_profile { id } }
      }
    GRAPHQL
  }.freeze

  let(:convention) { create(:convention, :with_notification_templates, signup_automation_mode: "ranked_choice") }
  let(:attendee) { create(:user_con_profile, convention:, ranked_choice_fallback_action: "waitlist") }
  let(:the_run) { create(:run, event: create(:event, convention:), starts_at: 1.day.from_now) }
  let(:other_run) { create(:run, event: create(:event, convention:), starts_at: 2.days.from_now) }
  let(:choice) do
    create(:signup_ranked_choice, user_con_profile: attendee, target_run: the_run, updated_by: attendee.user)
  end
  let(:constraint) { create(:ranked_choice_user_constraint, user_con_profile: attendee, maximum_signups: 1) }

  def run_edit(name, variables = instance_exec(&EDITS.fetch(name)))
    execute_graphql_query(MUTATIONS.fetch(name), user_con_profile: attendee, variables:)
  end

  def queue_state
    [
      attendee.signup_ranked_choices.order(:id).map(&:attributes),
      attendee.ranked_choice_user_constraints.order(:id).map(&:attributes),
      attendee.reload.ranked_choice_fallback_action
    ]
  end

  EDITS.each_key do |name|
    describe name do
      before do
        choice
        constraint
        other_run
      end

      it "is refused while a signup round is due but hasn't finished" do
        create(:signup_round, convention:, start: 1.minute.ago)
        variables = instance_exec(&EDITS.fetch(name))
        before = queue_state

        error = assert_raises(GraphqlTestExecutionError) { run_edit(name, variables) }

        assert_match REFUSAL, error.message
        assert_equal before, queue_state
      end

      it "is allowed once the round has been executed, with the next one still to come" do
        create(:signup_round, convention:, start: 1.day.ago, executed_at: 1.day.ago)
        create(:signup_round, convention:, start: 1.day.from_now)

        assert_nil run_edit(name)["errors"]
      end
    end
  end

  it "still allows other profile changes during a round" do
    create(:signup_round, convention:, start: 1.minute.ago)

    run_edit("updateUserConProfile", { "id" => attendee.id.to_s, "userConProfile" => { "nickname" => "Ace" } })

    assert_equal "Ace", attendee.reload.nickname
  end
end
