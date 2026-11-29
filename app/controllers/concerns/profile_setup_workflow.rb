# frozen_string_literal: true
# The rest of setting up a profile (filling it in, and accepting any clickwrap agreement) is left to the SPA.
module ProfileSetupWorkflow
  protected

  def ensure_user_con_profile_exists
    return unless convention && user_signed_in?
    return if user_con_profile

    result = SetupUserConProfileService.new(convention: convention, user: current_user, controller: self).call!
    @user_con_profile = result.user_con_profile
  end
end
