# frozen_string_literal: true
class Mutations::DeleteSignupRankedChoice < Mutations::BaseMutation
  include RefusesEditsDuringSignupRounds

  description "Deletes a SignupRankedChoice from a user's signup queue"

  field :signup_ranked_choice, Types::SignupRankedChoiceType, hash_key: :signup_ranked_choice, null: false do
    description "The SignupRankedChoice that has been deleted"
  end

  argument :id, ID, required: true, description: "The ID of the SignupRankedChoice to delete"

  load_and_authorize_model_with_id SignupRankedChoice, :id, :destroy

  def resolve(**_args)
    refuse_during_signup_round!(signup_ranked_choice.convention)

    signup_ranked_choice.destroy!

    { signup_ranked_choice: }
  end
end
