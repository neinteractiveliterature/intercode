# frozen_string_literal: true
class SyncForwardEmailService < CivilService::Service
  attr_reader :mappings_by_domain

  def initialize(mappings_by_domain:)
    @mappings_by_domain = mappings_by_domain
    @connection =
      Faraday.new(url: "https://api.forwardemail.net") do |conn|
        conn.request :authorization, :basic, ENV.fetch("FORWARDEMAIL_API_KEY"), ""
        conn.request :url_encoded
        conn.response :json
        conn.response :raise_error
      end
  end

  def inner_call
    existing_domains = fetch_domains
    return success if existing_domains.empty?

    mappings_by_domain.each_key do |domain|
      if existing_domains[domain].nil?
        Rails.logger.info "Creating domain #{domain}"
        @connection.post("/v1/domains", domain:, catchall: false)
      end

      Rails.logger.info("Syncing mappings for domain #{domain}")
      sync_mappings_for_domain(domain:)
    rescue StandardError => e
      Rails.logger.error("Error syncing mappings for domain #{domain}: #{e.message}")
      Rails.logger.error(e.backtrace.join("\n"))
    end

    success
  end

  # rubocop:disable-next Metrics/AbcSize,Metrics/MethodLength,Metrics/CyclomaticComplexity,Metrics/PerceivedComplexity
  def sync_mappings_for_domain(domain:)
    mappings = @mappings_by_domain[domain].index_by { |m| m.catch_all? ? "*" : m.inbound_local }
    return if mappings.nil?

    mapping_names = Set.new(mappings.keys)
    aliases_by_name = fetch_aliases(domain:)

    errors = []

    aliases = {}
    aliases_by_name.each do |alias_name, alias_entries|
      aliases[alias_name] = alias_entries.shift

      alias_entries.each do |a|
        delete_alias(alias_name:, id: a.fetch("id"), domain:)
      rescue StandardError => e
        Rails.logger.warn("Error while deleting duplicate alias #{alias_name}@#{domain}:\n#{e.message}")
        errors << e
      end
    end

    add_aliases = mapping_names - aliases.keys
    delete_aliases = Set.new(aliases.keys) - mapping_names
    check_aliases = mapping_names & aliases.keys

    add_aliases.each do |alias_name|
      mapping = mappings.fetch(alias_name)
      add_alias(alias_name:, domain:, recipients: mapping.destination_addresses)
    rescue StandardError => e
      Rails.logger.warn("Error while adding #{alias_name}@#{domain}\n#{e.message}")
      errors << e
    end

    delete_aliases.each do |alias_name|
      a = aliases.fetch(alias_name)
      delete_alias(alias_name:, id: a.fetch("id"), domain:)
    rescue StandardError => e
      Rails.logger.warn("Error while deleting #{alias_name}@#{domain}:\n#{e.message}")
      errors << e
    end

    check_aliases.each do |alias_name|
      mapping = mappings.fetch(alias_name)
      a = aliases.fetch(alias_name)

      if mapping.destination_addresses.sort != a.fetch("recipients").sort
        update_alias(alias_name:, domain:, id: a.fetch("id"), recipients: mapping.destination_addresses)
      end
    rescue StandardError => e
      Rails.logger.warn("Error while updating #{alias_name}@#{domain}\n#{e.message}")
      errors << e
    end

    { errors: }
  end

  def fetch_domains
    paginate_request("/v1/domains?pagination=true").index_by { |d| d["name"] }
  end

  def fetch_aliases(domain:)
    paginate_request("/v1/domains/#{domain}/aliases?pagination=true").group_by { |a| a["name"] }
  end

  def add_alias(alias_name:, domain:, recipients:)
    Rails.logger.info "Adding alias for #{alias_name}@#{domain}"
    @connection.post("/v1/domains/#{domain}/aliases", name: alias_name, recipients:)
  rescue StandardError => e
    report_alias_error(e, operation: "add_alias", domain:, alias_name:, recipients:)
    raise e
  end

  def delete_alias(alias_name:, id:, domain:)
    Rails.logger.info "Deleting alias for #{alias_name}@#{domain}"
    @connection.delete("/v1/domains/#{domain}/aliases/#{id}")
  rescue StandardError => e
    report_alias_error(e, operation: "delete_alias", domain:, alias_name:, id:)
    raise e
  end

  def update_alias(alias_name:, id:, domain:, recipients:)
    Rails.logger.info "Updating alias for #{alias_name}@#{domain}"
    @connection.put("/v1/domains/#{domain}/aliases/#{id}", recipients:)
  rescue StandardError => e
    report_alias_error(e, operation: "update_alias", domain:, alias_name:, id:, recipients:)
    raise e
  end

  # Tags make these searchable in Sentry, and the fingerprint gives each failing alias its own issue instead of folding
  # every ForwardEmail error on a domain into one.  The alias name is shown with #inspect so stray whitespace (a past
  # cause of failures) is visible.
  def report_alias_error(error, operation:, domain:, alias_name:, **extra)
    ErrorReporting.error(
      error,
      operation:,
      domain:,
      alias_name:,
      **extra,
      tags: {
        operation:,
        domain:,
        alias_name: alias_name.inspect
      },
      fingerprint: ["forward_email_alias_sync", operation, domain, alias_name, error.class.name]
    )
  end

  def paginate_request(path)
    response = @connection.get(path)
    return response if response.status != 200

    results = response.body

    while response.headers["X-Page-Current"].to_i < response.headers["X-Page-Count"].to_i
      uri = URI.parse(path)
      uri.query =
        Rack::Utils.build_query(
          Rack::Utils.parse_query(uri.query).merge("page" => response.headers["X-Page-Current"].to_i + 1)
        )
      response = @connection.get("#{path}&page=#{response.headers["X-Page-Current"].to_i + 1}")
      results += response.body
    end

    results
  end
end
