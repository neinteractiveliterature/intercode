# frozen_string_literal: true
class RegistrationsController < Devise::RegistrationsController
  include JSONSubmissionsOnly
  include RedirectWithAuthentication

  prepend_before_action :check_captcha, only: [:create] # rubocop:disable Rails/LexicallyScopedActionFilter
  prepend_before_action :disable_destroy, only: [:destroy] # rubocop:disable Rails/LexicallyScopedActionFilter
  # Prepended last so that it runs first: a failed captcha check responds with the form
  prepend_before_action :require_json_submission, only: %i[create update] # rubocop:disable Rails/LexicallyScopedActionFilter

  def new
    render_spa_shell
  end

  def edit
    render_spa_shell
  end

  private

  def check_captcha
    return if RootSite.instance.disable_captcha?

    result = TurnstileVerificationService.new(token: params["cf-turnstile-response"], remote_ip: request.remote_ip).call
    return if result.success?

    configure_permitted_parameters # we prepended, so this won't have run
    self.resource = resource_class.new sign_up_params
    resource.validate # Look for any other validation errors besides the captcha
    resource.errors.add :captcha, "failed verification"
    respond_with resource
  end

  def disable_destroy
    redirect_to root_path, alert: t("registrations.disable_destroy")
  end
end
