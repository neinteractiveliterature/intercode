# frozen_string_literal: true
class Mutations::WithdrawSignupRequest < Mutations::BaseMutation
  description "Withdraw signup request."
  field :signup_request,
        Types::SignupRequestType,
        hash_key: :signup_request,
        null: false,
        description: "The signup request that was withdrawn."

  argument :id, ID, required: false, description: "The ID of the signup request to withdraw."

  load_and_authorize_model_with_id SignupRequest, :id, :withdraw

  def resolve(**_args)
    signup_request.update!(state: "withdrawn", updated_by: current_user)

    { signup_request: }
  end
end
