# frozen_string_literal: true
class Mutations::UpdateUserConProfile < Mutations::BaseMutation
  include RefusesEditsDuringSignupRounds

  description "Update an existing user con profile."
  field :user_con_profile,
        Types::UserConProfileType,
        hash_key: :user_con_profile,
        null: false,
        description: "The user con profile that was updated."

  argument :id, ID, required: false, description: "The ID of the user con profile to update."
  argument :user_con_profile,
           Types::UserConProfileInputType,
           required: true,
           camelize: false,
           description: "The new attributes for the user con profile."

  attr_reader :user_con_profile

  load_and_authorize_model_with_id UserConProfile, :id, :update

  def resolve(**args)
    user_con_profile_attrs = args[:user_con_profile].to_h.stringify_keys
    if user_con_profile_attrs.key?("form_response_attrs_json")
      user_con_profile.assign_form_response_attributes(
        user_con_profile.filter_form_response_attributes_for_assignment(
          JSON.parse(user_con_profile_attrs.delete("form_response_attrs_json")),
          convention.user_con_profile_form.form_items,
          context[:pundit_user]
        )
      )
    end
    user_con_profile.assign_attributes(user_con_profile_attrs)
    refuse_during_signup_round!(user_con_profile.convention) if user_con_profile.ranked_choice_fallback_action_changed?

    user_con_profile.needs_update = false
    user_con_profile.save!

    { user_con_profile: }
  end
end
