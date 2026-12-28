# frozen_string_literal: true
class Mutations::UpdateSignupRankedChoicePriority < Mutations::BaseMutation
  include RefusesEditsDuringSignupRounds

  description "Change the priority of a SignupRankedChoice in a user's queue"

  field :signup_ranked_choice, Types::SignupRankedChoiceType, hash_key: :signup_ranked_choice, null: false do
    description "The SignupRankedChoice that has just been reprioritized"
  end

  argument :id, ID, required: true, description: "The ID of the SignupRankedChoice to update"
  argument :priority, Int, required: true, description: "The new priority to set the SignupRankedChoice to"

  load_and_authorize_model_with_id SignupRankedChoice, :id, :update

  def resolve(priority:, **_args)
    refuse_during_signup_round!(signup_ranked_choice.convention)

    signup_ranked_choice.update!(priority:)

    { signup_ranked_choice: }
  end
end
