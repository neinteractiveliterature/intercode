# frozen_string_literal: true

# Runs GraphQL requests on one of GraphQL-Ruby's two execution engines, while the app moves from the original engine
# (execute) to the new one (execute_next).  Both settings are read at runtime and are off by default:
#
# GRAPHQL_EXECUTION_NEXT=1
#   Queries run on the new engine.
#
# GRAPHQL_EXECUTION_NEXT_MUTATIONS=1
#   Mutations run on the new engine, along with anything sent in the same batch.  This is separate so that it can be
#   rolled back on its own.  Mutations are never compared (see below), since running one twice repeats its effects.
#
# GRAPHQL_EXECUTION_COMPARE_RATE=0.01
#   This fraction of query requests (not mutations) also runs on the other engine, and any difference in the results is
#   reported.  The response is still the one from the engine chosen above.  A sampled request does its work twice.  Each
#   one also gets a log line, so that no reports can be told apart from no comparisons.
#
# Once the original engine is gone, so is the need for this.
# rubocop:disable-next Metrics/ModuleLength
module GraphqlExecution
  # Running these a second time would repeat an effect that rolling back the database can't undo
  FIELDS_NOT_TO_REPEAT = ["account_onboarding_link"].freeze

  class << self
    def execute(query, **options)
      return execute_mutation(query, **options) if mutation?(query)
      return IntercodeSchema.execute(query, **options) unless switched_on?

      request = options.merge(query:)
      run([request]) { |engine, (only_request)| [run_one(engine, only_request)] }.first
    end

    def multiplex(requests)
      return multiplex_with_mutation(requests) if requests.any? { |request| mutation?(request[:query]) }
      return IntercodeSchema.multiplex(requests) unless switched_on?

      run(requests) { |engine, engine_requests| run_many(engine, engine_requests) }
    end

    def next_engine?
      ENV["GRAPHQL_EXECUTION_NEXT"] == "1"
    end

    def next_mutations?
      ENV["GRAPHQL_EXECUTION_NEXT_MUTATIONS"] == "1"
    end

    def compare_rate
      ENV.fetch("GRAPHQL_EXECUTION_COMPARE_RATE", "0").to_f
    end

    # A document that can't be parsed counts as not being a mutation: either engine will just report the error
    def mutation?(query)
      GraphQL
        .parse(query.to_s)
        .definitions
        .grep(GraphQL::Language::Nodes::OperationDefinition)
        .any? { |operation| operation.operation_type == "mutation" }
    rescue GraphQL::ParseError
      false
    end

    private

    # Whether anything other than the default applies to queries
    def switched_on?
      next_engine? || compare_rate.positive?
    end

    # Mutations are never sampled for comparison, so they run on one engine only
    def execute_mutation(query, **options)
      return IntercodeSchema.execute(query, **options) unless next_mutations?

      run_one(:next, options.merge(query:))
    end

    def multiplex_with_mutation(requests)
      next_mutations? ? IntercodeSchema.multiplex_next(requests) : IntercodeSchema.multiplex(requests)
    end

    def run(requests)
      chosen, other = next_engine? ? %i[next legacy] : %i[legacy next]
      return yield(chosen, requests) unless sample?(requests)

      # Executing a query writes to its context, so the second run needs copies made before the first
      copies = requests.map { |request| request.merge(context: request[:context].dup) }
      results, chosen_ms = timed { yield(chosen, requests) }
      other_ms = nil
      matched =
        compare(requests, results) do
          other_results, other_ms = timed { yield(other, copies) }
          other_results
        end
      log_comparison(requests, matched:, served_by: chosen, "#{chosen}_ms" => chosen_ms, "#{other}_ms" => other_ms)
      results
    end

    def timed
      start = Process.clock_gettime(Process::CLOCK_MONOTONIC, :float_millisecond)
      value = yield
      [value, (Process.clock_gettime(Process::CLOCK_MONOTONIC, :float_millisecond) - start).round(1)]
    end

    # One JSON line per sampled request.  The second engine to run finds some data already loaded, which flatters its
    # time, so the two times are only a rough guide to which is faster.
    def log_comparison(requests, **details)
      operations = requests.map { |request| operation_name(request) }
      Rails.logger.info({ event: "graphql_engine_comparison", operations:, **details }.to_json)
    end

    def operation_name(request)
      request[:operation_name].presence || "(unnamed)"
    end

    def sample?(requests)
      rand < compare_rate &&
        requests.none? { |request| FIELDS_NOT_TO_REPEAT.any? { |field| request[:query].to_s.include?(field) } }
    end

    def run_one(engine, request)
      options = request.except(:query)
      return IntercodeSchema.execute_next(request[:query], **options) if engine == :next

      IntercodeSchema.execute_legacy(request[:query], **options)
    end

    # The original engine's multiplex, as long as the new one isn't the schema's default
    def run_many(engine, requests)
      engine == :next ? IntercodeSchema.multiplex_next(requests) : IntercodeSchema.multiplex(requests)
    end

    # Whether the two runs agreed, or nil if they couldn't be compared.  Never lets a problem with the second run affect
    # the response.
    def compare(requests, results)
      # Anything the second run writes to the database is undone
      other_results = nil
      ActiveRecord::Base.transaction(requires_new: true) do
        other_results = yield.map(&:to_h)
        raise ActiveRecord::Rollback
      end

      # map first, so that every difference in a batch is reported, not only the first
      requests
        .zip(results, other_results)
        .map { |request, result, other_result| agreed?(request, result.to_h, other_result) }
        .all?
    rescue StandardError => e
      ErrorReporting.error(e, tags: { graphql_engine_comparison: true })
      nil
    end

    # Whether the results agree, reporting it if not.  Only says where they differ, never what they contain, since they
    # hold people's personal information.
    def agreed?(request, result, other_result)
      paths = GraphqlResultDifference.paths(result["data"], other_result["data"])
      errors_differ = error_messages(result) != error_messages(other_result)
      return true if paths.empty? && !errors_differ

      ErrorReporting.warn(
        "GraphQL execution engines disagree on #{operation_name(request)}",
        paths: paths.first(20),
        errors_differ:,
        current_user_id: request[:context][:current_user]&.id
      )
      false
    end

    # The new engine can report the same error more times than the original one, which isn't worth hearing about
    def error_messages(result)
      Array(result["errors"]).pluck("message").uniq.sort
    end
  end
end
