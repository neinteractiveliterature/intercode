# frozen_string_literal: true
class Mutations::WithdrawAllUserConProfileSignups < Mutations::BaseMutation
  description "Withdraw all user con profile signups."
  field :user_con_profile,
        Types::UserConProfileType,
        hash_key: :user_con_profile,
        null: false,
        camelize: false,
        description: "The user con profile that was withdrawn."

  argument :user_con_profile_id,
           ID,
           required: false,
           camelize: true,
           description: "The ID of the user profile whose signups should be withdrawn."

  attr_reader :user_con_profile

  def authorized?(args)
    @user_con_profile = convention.user_con_profiles.find(args[:user_con_profile_id])
    self.class.check_authorization(policy(user_con_profile), :withdraw_all_signups)
  end

  def resolve(**_args)
    user_con_profile
      .signups
      .where.not(state: "withdrawn")
      .find_each { |signup| EventWithdrawService.new(signup, current_user).call! }

    { user_con_profile: user_con_profile.reload }
  end
end
