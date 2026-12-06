# frozen_string_literal: true
class Mutations::WithdrawMySignup < Mutations::BaseMutation
  description "Withdraw my signup."
  field :signup, Types::SignupType, hash_key: :signup, null: false, description: "The signup that was withdrawn."
  argument :run_id, ID, required: false, camelize: true, description: "The ID of the run to use."

  attr_reader :signup

  define_authorization_check do |args|
    run = context[:convention].runs.find(args[:run_id])
    @signup = run.signups.where(user_con_profile_id: user_con_profile.id).where.not(state: "withdrawn").first

    raise GraphQL::ExecutionError, "You are not signed up for #{run.event.title}." unless signup

    policy(signup).withdraw?
  end

  def resolve(**_args)
    EventWithdrawService.new(signup, context[:current_user]).call!

    { signup: }
  end
end
