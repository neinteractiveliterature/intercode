# frozen_string_literal: true
class Mutations::AcceptClickwrapAgreement < Mutations::BaseMutation
  description "Accept clickwrap agreement."
  field :my_profile,
        Types::UserConProfileType,
        hash_key: :my_profile,
        null: false,
        description: "The current user's profile."

  def resolve
    user_con_profile.update!(accepted_clickwrap_agreement: true)
    { my_profile: user_con_profile }
  end
end
