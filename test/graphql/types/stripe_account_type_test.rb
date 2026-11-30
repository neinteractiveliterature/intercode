# frozen_string_literal: true
require "test_helper"

describe Types::StripeAccountType do
  let(:convention) { create(:convention, stripe_account_id: "acct_123") }
  let(:admin) do
    profile = create(:user_con_profile, convention:)
    create(:admin_staff_position, convention:).user_con_profiles << profile
    profile
  end
  let(:account) { Stripe::Account.construct_from(id: "acct_123", charges_enabled: false, details_submitted: true) }

  def query_stripe_account(selection)
    Stripe::Account.stub(:retrieve, account) do
      execute_graphql_query(
        "{ conventionByRequestHost { stripe_account { #{selection} } } }",
        user_con_profile: admin,
        context_attrs: {
          convention:
        }
      ).dig("data", "conventionByRequestHost", "stripe_account")
    end
  end

  it "reports whether details have been submitted separately from whether charges are enabled" do
    result = query_stripe_account("charges_enabled details_submitted")

    assert_equal({ "charges_enabled" => false, "details_submitted" => true }, result)
  end

  it "has Stripe send the browser back to the payments settings, however onboarding ends" do
    link_params = nil
    link = Struct.new(:url).new("https://connect.stripe.com/setup/onboarding")

    result =
      Stripe::AccountLink.stub(:create, ->(params) { (link_params = params) && link }) do
        query_stripe_account('account_onboarding_link(base_url: "https://con.example.com/events?x=1#top")')
      end

    assert_equal link.url, result["account_onboarding_link"]
    assert_equal "https://con.example.com/convention/edit#payments", link_params[:return_url]
    assert_equal "https://con.example.com/convention/edit#payments", link_params[:refresh_url]
  end
end
