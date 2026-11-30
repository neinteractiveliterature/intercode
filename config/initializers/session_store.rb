# frozen_string_literal: true

Rails.application.config.session_store :active_record_store, key: "_intercode_session_v2", expire_after: 2.weeks

# API mode leaves these out. Devise sign-in, OAuth authorization and "become user" need cookies and sessions, and
# uploads need their temporary files cleaned up. They go where Rails would otherwise have put them.
Rails.application.config.tap do |config|
  # Rails marks the session cookie secure itself only outside API mode
  config.session_options[:secure] = true if config.force_ssl

  config.middleware.insert_before Rack::Head, ActionDispatch::Cookies
  config.middleware.insert_before Rack::Head, config.session_store, config.session_options
  config.middleware.insert_after Rack::ETag, Rack::TempfileReaper
end
