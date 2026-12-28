# frozen_string_literal: true
class Mutations::UpdateRankedChoiceUserConstraint < Mutations::BaseMutation
  include RefusesEditsDuringSignupRounds

  description "Update a RankedChoiceUserConstraint by ID."

  field :ranked_choice_user_constraint,
        Types::RankedChoiceUserConstraintType,
        hash_key: :ranked_choice_user_constraint,
        null: false do
    description "The constraint after being updated."
  end

  argument :id, ID, required: true, description: "The ID of the constraint to update."
  argument :ranked_choice_user_constraint, Types::RankedChoiceUserConstraintInputType, required: true do
    description "The updated values to use for this constraint."
  end

  load_and_authorize_model_with_id RankedChoiceUserConstraint, :id, :update

  def resolve(**args)
    refuse_during_signup_round!(ranked_choice_user_constraint.user_con_profile.convention)

    ranked_choice_user_constraint.update!(args[:ranked_choice_user_constraint].to_h)

    { ranked_choice_user_constraint: }
  end
end
