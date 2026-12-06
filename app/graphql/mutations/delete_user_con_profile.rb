# frozen_string_literal: true
class Mutations::DeleteUserConProfile < Mutations::BaseMutation
  description "Delete a user con profile."
  field :user_con_profile,
        Types::UserConProfileType,
        hash_key: :user_con_profile,
        null: false,
        description: "The user con profile that was deleted."

  argument :id, ID, required: false, description: "The ID of the user con profile to delete."

  load_and_authorize_convention_associated_model :user_con_profiles, :id, :destroy

  def resolve(**_args)
    user_con_profile.destroy!

    { user_con_profile: }
  end
end
