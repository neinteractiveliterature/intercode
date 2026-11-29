# frozen_string_literal: true
require "test_helper"

class DeviseJSONSubmissionsTest < ActionDispatch::IntegrationTest
  let(:user) { create(:user) }

  before do
    create(:root_site)
    https!
  end

  it "refuses to sign up from an HTML form" do
    assert_no_difference -> { User.count } do
      post "/users",
           params: {
             user: {
               email: "new@example.com",
               password: "correct horse battery staple",
               first_name: "New",
               last_name: "Person"
             }
           }
    end

    assert_response :not_acceptable
  end

  it "refuses a password reset request from an HTML form, without sending anything" do
    assert_no_emails { post "/users/password", params: { user: { email: user.email } } }

    assert_response :not_acceptable
  end

  it "refuses a password reset from an HTML form" do
    put "/users/password", params: { user: { reset_password_token: "bad", password: "x" } }

    assert_response :not_acceptable
  end

  it "refuses an account update from an HTML form" do
    sign_in user

    put "/users", params: { user: { first_name: "Changed", current_password: user.password } }

    assert_response :not_acceptable
    assert_not_equal "Changed", user.reload.first_name
  end

  it "says what is wrong with a JSON submission" do
    post "/users/password", params: { user: { email: "nobody@example.com" } }, as: :json

    assert_response :unprocessable_entity
    assert response.parsed_body["errors"].key?("email")
  end
end
