# frozen_string_literal: true
class Mutations::WithdrawUserSignup < Mutations::BaseMutation
  description "Withdraw user signup."
  field :signup, Types::SignupType, hash_key: :signup, null: false, description: "The signup that was withdrawn."
  argument :run_id, ID, required: false, camelize: true, description: "The ID of the run to use."
  argument :suppress_confirmation,
           Boolean,
           required: false,
           camelize: false,
           description: "If true, don't send a confirmation notification."
  argument :suppress_notifications,
           Boolean,
           required: false,
           camelize: false,
           description: "If true, don't send notifications about this change."
  argument :user_con_profile_id,
           ID,
           required: false,
           camelize: true,
           description: "The ID of the user profile whose signup should be withdrawn."

  attr_reader :signup

  define_authorization_check do |args|
    run = convention.runs.find(args[:run_id])
    @signup = run.signups.where(user_con_profile_id: args[:user_con_profile_id]).where.not(state: "withdrawn").first

    raise GraphQL::ExecutionError, "That user is not signed up for #{run.event.title}." unless signup

    policy(signup).withdraw?
  end

  def resolve(**args)
    EventWithdrawService.new(
      signup,
      context[:current_user],
      suppress_notifications: args[:suppress_notifications],
      suppress_confirmation: args[:suppress_confirmation]
    ).call!

    { signup: }
  end
end
