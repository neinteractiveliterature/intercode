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
  field :details_submitted,
        Boolean,
        null: false,
        description: "Whether the account holder has submitted their details to Stripe"
  field :display_name, String, resolve_each: true, null: true, description: "The name of the account as shown in Stripe"
  field :email, String, null: true, hash_key: "email", description: "The email address of the account"

  each_resolver :display_name do |record, _context|
    record.settings&.dashboard&.display_name
  end

  # Stripe sends the browser back to the same place whether the account holder finished or the link had expired: the
  # payments settings, which show how far setup got and offer a new link. The webhook records when charges are enabled.
  each_resolver :account_onboarding_link do |record, _context, base_url:|
    settings_url = URI.parse(base_url)
    settings_url.path = "/convention/edit"
    settings_url.query = nil
    settings_url.fragment = "payments"

    Stripe::AccountLink.create(
      { account: record.id, refresh_url: settings_url.to_s, return_url: settings_url.to_s, type: "account_onboarding" }
    ).url
  end
end
