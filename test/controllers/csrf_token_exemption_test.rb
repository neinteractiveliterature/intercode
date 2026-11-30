# frozen_string_literal: true
require "test_helper"

# Which requests need a CSRF token: all of them, except ones carrying a good OAuth token of the user they act as
class CsrfTokenExemptionTest < ActionDispatch::IntegrationTest
  let(:convention) { create(:convention, :with_standard_content) }
  let(:admin) { create(:site_admin, password: "password123", password_confirmation: "password123") }
  let(:admin_profile) { create(:user_con_profile, convention:, user: admin) }
  let(:subject_profile) { create(:user_con_profile, convention:) }
  let(:other_user) { create(:user) }
  let(:mutation) { <<~GRAPHQL }
    mutation UpdateNickname($id: ID!) {
      updateUserConProfile(input: { id: $id, user_con_profile: { nickname: "Changed" } }) {
        user_con_profile { id }
      }
    }
  GRAPHQL

  setup do
    @previous_settings = controller_classes.map(&:allow_forgery_protection)
    controller_classes.each { |klass| klass.allow_forgery_protection = true }
    create(:root_site)
    create(:oauth_application, is_intercode_frontend: true, confidential: false)
    admin_profile
    subject_profile
    host! convention.domain
  end

  teardown { controller_classes.zip(@previous_settings).each { |klass, value| klass.allow_forgery_protection = value } }

  def controller_classes
    [ApplicationController, ActionController::Base]
  end

  def sign_in_with_session
    post "/users/sign_in",
         params: {
           user: {
             email: admin.email,
             password: "password123"
           }
         },
         headers: csrf_header("signIn"),
         as: :json
    assert_response :success
  end

  def csrf_header(name)
    get "/authenticity_tokens"
    { "X-CSRF-Token" => response.parsed_body.fetch(name) }
  end

  def access_token(user, revoked: false, expires_in: 1.hour)
    token =
      Doorkeeper::AccessToken.create!(
        application: create(:oauth_application),
        resource_owner_id: user.id,
        scopes: Doorkeeper.config.scopes.to_s,
        expires_in:
      )
    token.revoke if revoked
    token.plaintext_token
  end

  def bearer(token)
    { "Authorization" => "Bearer #{token}" }
  end

  def become(query: nil, headers: {})
    post "/user_con_profiles/#{subject_profile.id}/become#{query}", params: { justification: "testing" }, headers:
  end

  def update_nickname(query: nil, headers: {})
    post "/graphql#{query}", params: { query: mutation, variables: { id: admin_profile.id }.to_json }, headers:
  end

  def assert_become_refused
    assert_equal 0, AssumedIdentitySession.count
  end

  def assert_became
    assert_redirected_to "http://#{convention.domain}/"
    assert_equal 1, AssumedIdentitySession.count
  end

  def assert_nickname_unchanged
    assert_not_equal "Changed", admin_profile.reload.nickname
  end

  def assert_nickname_changed
    assert_equal "Changed", admin_profile.reload.nickname, response.body
  end

  # Forged requests: the browser sends the admin's session cookie, and the attacker chooses everything else
  {
    "no token at all" => -> { {} },
    "another user's token in the query string" => -> { { query: "?access_token=#{access_token(other_user)}" } },
    "another user's token in the bearer_token parameter" => -> do
      { query: "?bearer_token=#{access_token(other_user)}" }
    end,
    "another user's token in the Authorization header" => -> { { headers: bearer(access_token(other_user)) } },
    "a revoked token of another user" => -> { { query: "?access_token=#{access_token(other_user, revoked: true)}" } },
    "a revoked token of the same user" => -> { { query: "?access_token=#{access_token(admin, revoked: true)}" } },
    "an expired token of the same user" => -> { { query: "?access_token=#{access_token(admin, expires_in: -1.hour)}" } }
  }.each do |description, forgery|
    describe "with #{description}" do
      setup { sign_in_with_session }

      it "refuses to become another user" do
        become(**instance_exec(&forgery))

        assert_become_refused
      end

      it "refuses a GraphQL mutation" do
        update_nickname(**instance_exec(&forgery))

        assert_nickname_unchanged
      end
    end
  end

  it "becomes another user with a CSRF token" do
    sign_in_with_session

    become(headers: csrf_header("assumeIdentity"))

    assert_became
  end

  it "refuses to become another user from another origin, even with the CSRF token" do
    sign_in_with_session

    become(headers: csrf_header("assumeIdentity").merge("Origin" => "https://elsewhere.example.com"))

    assert_become_refused
  end

  it "becomes another user with the signed-in user's OAuth token" do
    sign_in_with_session

    become(headers: bearer(access_token(admin)))

    assert_became
  end

  it "runs a mutation with the signed-in user's OAuth token" do
    sign_in_with_session

    update_nickname(headers: bearer(access_token(admin)))

    assert_nickname_changed
  end

  it "runs a mutation with an OAuth token and no session" do
    update_nickname(headers: bearer(access_token(admin)))

    assert_nickname_changed
  end

  # A leftover session for someone else on this host: the frontend sends the CSRF token alongside its OAuth token
  it "runs a mutation with a CSRF token when the OAuth token is someone else's" do
    sign_in_with_session

    update_nickname(headers: csrf_header("graphql").merge(bearer(access_token(other_user))))

    assert_nickname_changed
  end

  describe "reverting" do
    setup do
      sign_in_with_session
      become(headers: csrf_header("assumeIdentity"))
      assert_became
    end

    def revert(query: nil, headers: {})
      post "/user_con_profiles/revert_become#{query}", headers:
    end

    def assert_still_assuming
      assert_nil AssumedIdentitySession.last.finished_at
    end

    def assert_reverted
      assert_not_nil AssumedIdentitySession.last.finished_at
    end

    it "refuses without a token" do
      revert

      assert_still_assuming
    end

    it "refuses with another user's token" do
      revert(query: "?access_token=#{access_token(other_user)}")

      assert_still_assuming
    end

    it "reverts with a CSRF token" do
      revert(headers: csrf_header("assumeIdentity"))

      assert_reverted
    end

    it "reverts with the assumed user's OAuth token" do
      revert(headers: bearer(access_token(subject_profile.user)))

      assert_reverted
    end
  end
end
