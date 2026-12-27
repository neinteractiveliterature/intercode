# frozen_string_literal: true

require_relative "boot"

require "rails"

# Everything in rails/all except Action Cable, which this app doesn't use
%w[
  active_record/railtie
  active_storage/engine
  action_controller/railtie
  action_view/railtie
  action_mailer/railtie
  active_job/railtie
  action_mailbox/engine
  action_text/engine
  rails/test_unit/railtie
].each { |railtie| require railtie }

require File.expand_path("lib/intercode/virtual_host_constraint", Rails.root)

# Require the gems listed in Gemfile, including any gems
# you've limited to :test, :development, or :production.
Bundler.require(*Rails.groups)

module Intercode
  class Application < Rails::Application
    config.load_defaults 7.1

    # API mode leaves out middleware that the app needs, which is added back in config/initializers/session_store.rb.
    # Development keeps its HTML error pages. (This has to be set before api_only, which otherwise chooses.)
    config.debug_exception_response_format = :default
    config.api_only = true

    # Please, add to the `ignore` list any other `lib` subdirectories that do
    # not contain `.rb` files, or that should not be reloaded or eager loaded.
    # Common ones are `templates`, `generators`, or `middleware`, for example.
    config.autoload_lib(ignore: %w[assets tasks])

    config.hosts << ENV.fetch("ASSETS_HOST", nil) if ENV["ASSETS_HOST"].present?
    config.hosts << /.*#{Regexp.escape(ENV.fetch("INTERCODE_HOST", nil))}/ if ENV["INTERCODE_HOST"].present?
    config.hosts << ->(host) { Convention.where(domain: host).any? }
    config.hosts = [/.*/] if Rails.env.test?
    config.host_authorization = { exclude: ->(request) { request.path =~ %r{\A/healthz(\z|/)} } }

    # Settings in config/environments/* take precedence over those specified here.
    # Application configuration can go into files in config/initializers
    # -- all .rb files in that directory are automatically loaded after loading
    # the framework and any gems in your application.

    config.active_job.queue_adapter = :shoryuken
    # A second deployment with the same RAILS_ENV (staging) sets QUEUE_NAME_PREFIX so that it doesn't share queues or
    # scheduled rules with production
    config.active_job.queue_name_prefix = ENV["QUEUE_NAME_PREFIX"].presence || "intercode_#{Rails.env}"

    config.middleware.insert_after ActionDispatch::Executor, Intercode::FindVirtualHost
    config.middleware.use Rack::Deflater

    # To enable tsvectors and triggers; hopefully can get rid of this at some point :(
    config.active_record.schema_format = :sql

    config.generators do |g|
      g.template_engine :erb
      g.test_framework :test_unit, fixture: false
      g.stylesheets false
      g.javascripts false
    end

    # The default locale is :en and all translations from config/locales/*.rb,yml are auto loaded.
    # config.i18n.load_path += Dir[Rails.root.join('my', 'locales', '*.{rb,yml}').to_s]
    # config.i18n.default_locale = :de

    config.autoload_once_paths << "#{root}/app/serializers"

    %w[liquid_drops notifiers presenters services].each do |subdir|
      config.eager_load_paths << Rails.root.join("app/#{subdir}")
    end

    config.to_prepare do
      # The authorization and authorized applications pages are part of the SPA. The only Doorkeeper view still
      # rendered for them (form_post) is a complete response that needs no layout.
      [Doorkeeper::AuthorizationsController, Doorkeeper::AuthorizedApplicationsController].each do |controller|
        controller.layout false
        controller.include DoorkeeperSpaShell
      end

      DeviseController.respond_to :html, :json
    end
  end
end
