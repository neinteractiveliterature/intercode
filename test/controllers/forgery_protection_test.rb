# frozen_string_literal: true
require "test_helper"

# The tokens from /authenticity_tokens are made by an API controller but checked by Devise's, Doorkeeper's and Active
# Storage's, which descend from ActionController::Base
class ForgeryProtectionTest < ActionDispatch::IntegrationTest
  let(:user) { create(:user, password: "password123", password_confirmation: "password123") }
  let(:application) { create(:oauth_application, redirect_uri: "https://example.com/callback", confidential: true) }
  let(:authorization_params) do
    {
      client_id: application.uid,
      redirect_uri: application.redirect_uri,
      response_type: "code",
      scope: "public",
      code_challenge: "a" * 43,
      code_challenge_method: "S256"
    }
  end

  it "configures both parent controllers the same way" do
    %i[
      allow_forgery_protection
      forgery_protection_origin_check
      forgery_protection_strategy
      log_warning_on_csrf_failure
      per_form_csrf_tokens
      request_forgery_protection_token
    ].each do |setting|
      assert_equal WebController.public_send(setting), ApplicationController.public_send(setting), setting.to_s
    end
    assert_instance_of WebController.csrf_token_storage_strategy.class,
                       ApplicationController.csrf_token_storage_strategy
  end

  describe "with CSRF protection turned on" do
    let(:controller_classes) { [ApplicationController, ActionController::Base] }

    setup do
      @previous_settings = controller_classes.map(&:allow_forgery_protection)
      controller_classes.each { |klass| klass.allow_forgery_protection = true }
    end

    teardown do
      controller_classes.zip(@previous_settings).each { |klass, value| klass.allow_forgery_protection = value }
    end

    def authenticity_tokens
      get "/authenticity_tokens"
      response.parsed_body
    end

    def sign_in_with(headers)
      post "/users/sign_in", params: { user: { email: user.email, password: "password123" } }, headers:, as: :json
    end

    def assert_refused
      assert_response :unprocessable_content
      assert_includes response.body, "InvalidAuthenticityToken"
      assert_equal 0, Doorkeeper::AccessGrant.where(application_id: application.id).count
    end

    def signed_in?
      get "/oauth/authorized_applications.json"
      response.successful?
    end

    it "signs in with the sign-in token" do
      sign_in_with("X-CSRF-Token" => authenticity_tokens["signIn"])

      assert signed_in?
    end

    it "does not keep a sign-in without a token" do
      sign_in_with({})

      assert_not signed_in?
    end

    it "grants an authorization with its token" do
      sign_in user

      post "/oauth/authorize",
           params: authorization_params,
           headers: {
             "X-CSRF-Token" => authenticity_tokens["grantAuthorization"]
           }

      assert_response :redirect
      assert_equal 1, Doorkeeper::AccessGrant.where(application_id: application.id).count
    end

    it "denies an authorization with its token" do
      sign_in user

      # In the body, as the consent page's form sends it
      post "/oauth/authorize/deny",
           params: authorization_params.merge(authenticity_token: authenticity_tokens["denyAuthorization"])

      assert_includes response.location, "error=access_denied"
      assert_equal 0, Doorkeeper::AccessGrant.where(application_id: application.id).count
    end

    it "refuses to deny with the token for granting" do
      sign_in user
      token = authenticity_tokens["grantAuthorization"]

      post "/oauth/authorize/deny", params: authorization_params.merge(authenticity_token: token)

      assert_refused
    end

    it "refuses a token made for a different form" do
      sign_in user
      token = authenticity_tokens["signIn"]

      post "/oauth/authorize", params: authorization_params, headers: { "X-CSRF-Token" => token }

      assert_refused
    end

    it "refuses a request from another origin, even with the right token" do
      sign_in user
      token = authenticity_tokens["grantAuthorization"]

      post "/oauth/authorize",
           params: authorization_params,
           headers: {
             "X-CSRF-Token" => token,
             "Origin" => "https://elsewhere.example.com"
           }

      assert_refused
    end

    it "accepts a direct upload with its token, and refuses one without" do
      blob = { filename: "a.txt", byte_size: 1, checksum: Digest::MD5.base64digest("a"), content_type: "text/plain" }
      token = authenticity_tokens["railsDirectUploads"]

      post "/rails/active_storage/direct_uploads", params: { blob: }, as: :json
      assert_refused

      post "/rails/active_storage/direct_uploads", params: { blob: }, headers: { "X-CSRF-Token" => token }, as: :json
      assert_response :success
    end
  end
end
