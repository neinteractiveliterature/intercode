# frozen_string_literal: true
require "intercode/virtual_host_constraint"

Intercode::Application.routes.draw do
  use_doorkeeper_openid_connect
  # Applications are managed in the SPA (/admin_oauth_applications), through GraphQL
  use_doorkeeper { skip_controllers :applications }
  # The consent page submits a form, which can't send Doorkeeper's DELETE /oauth/authorize, so denying has its own URL
  post "/oauth/authorize/deny", to: "doorkeeper/authorizations#destroy", as: :deny_oauth_authorization

  post "/graphql", to: "graphql#execute"
  devise_for :users, controllers: { passwords: "passwords", registrations: "registrations", sessions: "sessions" }
  get "/authenticity_tokens", to: "authenticity_tokens#show"
  get "/client_configuration", to: "client_configuration#show"
  get "/og-shell", to: "og_shell#show"
  post "/oauth_session/exchange", to: "oauth_sessions#exchange"
  post "/oauth_session/refresh", to: "oauth_sessions#refresh"
  post "/oauth_session/sign_out", to: "oauth_sessions#sign_out"
  post "/sns_notifications", to: "sns_notifications#create"
  post "/stripe_webhook/account", to: "stripe_webhooks#account"
  post "/stripe_webhook/connect", to: "stripe_webhooks#connect"
  get "/email_forwarders/:address", to: "email_forwarders#show", constraints: { address: /.+@.+/ }

  get "/healthz" => "health#healthz"

  direct :cdn_upload do |model, options|
    # Without an uploads host, leave :host out entirely (a nil would override it) so links use the request's host
    uploads_host = ENV["UPLOADS_HOST"].presence
    options = options.merge(host: uploads_host) if uploads_host

    if model.respond_to?(:signed_id)
      route_for(:rails_service_blob_proxy, model.signed_id, model.filename, options)
    else
      signed_blob_id = model.blob.signed_id
      variation_key = model.variation.key
      filename = model.blob.filename

      route_for(:rails_blob_representation_proxy, signed_blob_id, variation_key, filename, options)
    end
  end

  # All of these pages must be within the virtual host
  constraints(Intercode::VirtualHostConstraint.new) do
    resources :user_con_profiles, only: [] do
      collection { post :revert_become }

      member { post :become }
    end

    get "calendars/user_schedule/:id" => "calendars#user_schedule", :as => :user_schedule

    namespace :csv_exports do
      get :coupons
      get :event_proposals
      get :orders
      get :ranked_choice_decisions
      get :run_signup_changes
      get :run_signups
      get :runs
      get :signup_changes
      get :user_con_profiles
    end
  end

  get "csv_exports/users" => "csv_exports#users"
  get "/sitemap.xml" => "sitemaps#show"

  spa_path_constraint = { extra: %r{(?!(rails/active_storage|uploads|packs|assets)/).*} }

  get "/(*extra)" => "spa_shell#show", :as => :root, :constraints => spa_path_constraint
end
# rubocop:enable Metrics/BlockLength
