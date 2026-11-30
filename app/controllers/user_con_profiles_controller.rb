# frozen_string_literal: true
class UserConProfilesController < ApplicationController
  include SendCsv
  include OAuthSessionManagement

  # Normally we'd just use the name of the resource as the instance variable name.  Here that'd be
  # @user_con_profile, which is unsafe for us to use because ApplicationController uses it to mean
  # the current user, and we use that for authorization checking.  So instead, we'll call the user
  # con profile we're working on the "subject profile" (as in the subject of our actions).
  before_action :authorize_admin_profiles, except: [:revert_become]

  def become
    identity_assumer = assumed_identity_from_profile || user_con_profile
    subject_profile = convention.user_con_profiles.find(params.expect(:id))
    authorize subject_profile, :become?

    new_session =
      AssumedIdentitySession.new(
        assumed_profile: subject_profile,
        assumer_profile: identity_assumer,
        justification: params[:justification],
        started_at: Time.current
      )

    unless new_session.save
      respond_to do |format|
        format.json { render json: { errors: new_session.errors }, status: :unprocessable_content }
      end
      return
    end

    sign_in_as_assumed_identity(new_session)
    redirect_to root_url
  end

  def revert_become
    return redirect_to root_url unless assumed_identity_from_profile

    current_session = assumed_identity_session

    regular_user_con_profile = assumed_identity_from_profile
    sign_in regular_user_con_profile.user
    session.delete(:assumed_identity_from_profile_id)
    session.delete(:assumed_identity_session_id)
    current_session&.update!(finished_at: Time.current)
    issue_oauth_session_for_user(regular_user_con_profile.user)
    redirect_to root_url
  end

  private

  def sign_in_as_assumed_identity(assumed_identity_session)
    user = assumed_identity_session.assumed_profile.user
    sign_in user
    session[:assumed_identity_from_profile_id] = assumed_identity_session.assumer_profile_id
    session[:assumed_identity_session_id] = assumed_identity_session.id
    issue_oauth_session_for_user(user)
  end

  # Only allow people who can update arbitrary user con profiles for this convention to access this
  # controller. In other words, users shouldn't be able to access even their own profile here
  # (because they could use this controller to escalate their privileges).
  def authorize_admin_profiles
    authorize convention, :view_attendees?
  end
end
