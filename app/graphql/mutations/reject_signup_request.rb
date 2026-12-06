# frozen_string_literal: true
class Mutations::RejectSignupRequest < Mutations::BaseMutation
  description "Reject signup request."
  field :signup_request,
        Types::SignupRequestType,
        hash_key: :signup_request,
        null: false,
        description: "The signup request that was rejected."

  argument :id, ID, required: false, description: "The ID of the signup request to reject."

  load_and_authorize_model_with_id SignupRequest, :id, :reject

  def resolve(**_args)
    signup_request.update!(state: "rejected")

    { signup_request: }
  end
end
