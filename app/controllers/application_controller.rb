# frozen_string_literal: true
# The parent of the app's own controllers. Devise's and Doorkeeper's inherit from WebController instead.
class ApplicationController < ActionController::API
  # Rails applies the app's forgery protection settings to ActionController::Base only, so they're copied from there.
  # Without them, per-form tokens and the Origin check would be off, and protection would be on in tests.
  FORGERY_PROTECTION_SETTINGS = %i[
    allow_forgery_protection
    forgery_protection_origin_check
    log_warning_on_csrf_failure
    per_form_csrf_tokens
  ].freeze

  # What ActionController::API leaves out that the app uses
  include ActionController::Cookies
  include ActionController::HttpAuthentication::Token::ControllerMethods
  include ActionController::MimeResponds
  include ActionController::RequestForgeryProtection

  FORGERY_PROTECTION_SETTINGS.each { |setting| public_send("#{setting}=", ActionController::Base.public_send(setting)) }

  include IntercodeControllerBehavior

  private

  # Devise also signs the user out of a request that fails the CSRF check, but including RequestForgeryProtection above
  # puts Rails' version in front of Devise's, so Devise's part is repeated here.
  def handle_unverified_request
    super
    request.env["devise.skip_storage"] = true
    sign_out_all_scopes(false)
  end
end
