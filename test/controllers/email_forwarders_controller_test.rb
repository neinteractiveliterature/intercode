# frozen_string_literal: true
require "test_helper"

class EmailForwardersControllerTest < ActionDispatch::IntegrationTest
  setup do
    @previous_token = ENV.fetch("EMAIL_FORWARDERS_API_TOKEN", nil)
    ENV["EMAIL_FORWARDERS_API_TOKEN"] = "forwarders-test-token"
  end

  teardown { ENV["EMAIL_FORWARDERS_API_TOKEN"] = @previous_token }

  def show(token)
    headers = token ? { "Authorization" => ActionController::HttpAuthentication::Token.encode_credentials(token) } : {}
    get "/email_forwarders/nobody@example.com", headers:
  end

  it "lists forwarding addresses for the right API token" do
    show("forwarders-test-token")

    assert_response :success
    assert response.parsed_body.key?("forward_addresses")
  end

  it "refuses a missing or wrong API token" do
    show(nil)
    assert_response :unauthorized

    show("wrong")
    assert_response :unauthorized
  end
end
