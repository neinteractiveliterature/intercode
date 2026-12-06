# frozen_string_literal: true
class Mutations::AcceptSignupRequest < Mutations::BaseMutation
  description "Accept signup request."
  field :signup, Types::SignupType, hash_key: :signup, null: false, description: "The signup that was accepted."
  field :signup_request,
        Types::SignupRequestType,
        hash_key: :signup_request,
        null: false,
        description: "The signup request that was accepted."

  argument :id, ID, required: false, description: "The ID of the signup request to accept."

  load_and_authorize_model_with_id SignupRequest, :id, :accept

  def resolve(**_args)
    result = AcceptSignupRequestService.new(signup_request:, whodunit: current_user).call

    raise GraphQL::ExecutionError, result.errors.full_messages.join(", ") if result.failure?

    { signup: result.signup, signup_request: }
  end
end
