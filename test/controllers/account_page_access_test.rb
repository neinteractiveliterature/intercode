# frozen_string_literal: true
require "test_helper"

class AccountPageAccessTest < ActionDispatch::IntegrationTest
  let(:user) { create(:user) }
  let(:browser_headers) { { "Accept" => "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8" } }
  let(:root_site_url) { Doorkeeper::OpenidConnect.configuration.issuer.call }
  let(:root_site_host) { URI(root_site_url).host }

  before do
    create(:root_site)
    https!
  end

  describe "on the root site" do
    before { host! root_site_host }

    it "sends a signed-out browser to sign in, and back to the account page afterward" do
      get "/users/edit", headers: browser_headers

      assert_redirected_to "https://#{root_site_host}/users/sign_in"

      post "/users/sign_in", params: { user: { email: user.email, password: user.password } }, as: :json

      assert_response :success
      assert_equal "/users/edit", response.parsed_body["location"]
    end

    it "answers a signed-out JSON request with the error" do
      get "/users/edit", headers: { "Accept" => "application/json" }

      assert_response :unauthorized
      assert response.parsed_body["error"].present?
    end

    it "answers a failed JSON sign-in with the error" do
      post "/users/sign_in", params: { user: { email: user.email, password: "wrong" } }, as: :json

      assert_response :unauthorized
      assert response.parsed_body["error"].present?
    end
  end

  describe "on a convention's site" do
    let(:convention) { create(:convention) }

    before { host! convention.domain }

    it "sends a signed-out browser to the root site's account page" do
      get "/users/edit", headers: browser_headers

      assert_redirected_to URI.join(root_site_url, "/users/edit").to_s
    end

    it "sends a signed-in browser there too" do
      sign_in user

      get "/users/edit", headers: browser_headers

      assert_redirected_to URI.join(root_site_url, "/users/edit").to_s
    end
  end
end
