# frozen_string_literal: true
require "test_helper"

# Rails leaves profile setup and clickwrap agreements to the SPA, so requests it answers itself aren't redirected for
# them.
class PageBehaviorTest < ActionDispatch::IntegrationTest
  let(:convention) { create(:convention, :with_standard_content, clickwrap_agreement: "Be nice") }
  let(:user_con_profile) do
    create(:user_con_profile, convention:, needs_update: true, accepted_clickwrap_agreement: false)
  end

  before do
    host! convention.domain
    sign_in user_con_profile.user
  end

  it "answers someone who still has to set up their profile and accept the agreement" do
    get "/calendars/user_schedule/#{user_con_profile.ical_secret}"

    assert_response :ok
    assert_equal "text/calendar", response.media_type
  end

  it "still gives someone signing in to a convention for the first time a profile there" do
    user = create(:user)
    sign_in user

    assert_difference -> { convention.user_con_profiles.where(user:).count }, 1 do
      get "/calendars/user_schedule/#{user_con_profile.ical_secret}"
    end
  end
end
