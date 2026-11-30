# frozen_string_literal: true
# FindVirtualHost is inserted after ActionDispatch::Executor in application.rb, so
# env["intercode.convention"] is set before Rack::Cors runs its origin check.
Rails.application.config.middleware.insert_after Intercode::FindVirtualHost, Rack::Cors do
  allow do
    origins do |source, env|
      if env["intercode.convention"]
        true
      else
        source_uri =
          begin
            URI.parse(source)
          rescue StandardError
            nil
          end

        host = source_uri&.host
        intercode_host = ENV.fetch("INTERCODE_HOST", nil)
        # Allow INTERCODE_HOST itself and convention subdomains (e.g. for OIDC discovery from a convention page)
        if intercode_host && (host == intercode_host || host&.end_with?(".#{intercode_host}"))
          true
        else
          # this might be a request to a backend-only domain where the browser is on a frontend page
          Convention.find_by(domain: host).present?
        end
      end
    end

    # No resource allows credentials: the frontend only calls its own origin, and other conventions' sites, which may
    # share a registrable domain with this one, mustn't be able to make requests with the visitor's session
    resource "/rails/active_storage/direct_uploads", methods: %i[post]
    resource "*", headers: :any, methods: %i[get put post delete]
  end

  # allow do
  #   origins "*"
  #   resource "*", headers: :any, methods: %i[get]
  # end
end
