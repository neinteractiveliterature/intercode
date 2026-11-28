# frozen_string_literal: true
class Types::StripeAccountType < Types::BaseObject
  description "A Stripe account that receives payments for a convention"
  field :id, ID, null: false, description: "The ID of this Stripe account"

  field :account_onboarding_link,
        String,
        resolve_each: true,
        null: false,
        description: "A link for setting up the account on Stripe" do
    argument :base_url,
             String,
             required: true,
             camelize: false,
             description: "The URL of the site to return to afterwards"
  end

  field :charges_enabled, Boolean, null: false, description: "Whether the account can accept charges"
  field :display_name, String, resolve_each: true, null: true, description: "The name of the account as shown in Stripe"
  field :email, String, null: true, hash_key: "email", description: "The email address of the account"

  each_resolver :display_name do |record, _context|
    record.settings&.dashboard&.display_name
  end

  each_resolver :account_onboarding_link do |record, _context, base_url:|
    refresh_url = URI.parse(base_url)
    refresh_url.path = "/stripe_account/refresh"

    return_url = URI.parse(base_url)
    return_url.path = "/stripe_account/return"

    Stripe::AccountLink.create(
      { account: record.id, refresh_url: refresh_url.to_s, return_url: return_url.to_s, type: "account_onboarding" }
    ).url
  end
end
