# frozen_string_literal: true

# Runs GraphQL requests on one of GraphQL-Ruby's two execution engines, while the app moves from the original engine
# (execute) to the new one (execute_next).  Both settings are read at runtime and are off by default:
#
# GRAPHQL_EXECUTION_NEXT=1
#   Queries run on the new engine.  Mutations haven't been converted, so they always run on the original one.
#
# GRAPHQL_EXECUTION_COMPARE_RATE=0.01
#   This fraction of query requests also runs on the other engine, and any difference in the results is reported.  The
#   response is still the one from the engine chosen above.  A sampled request does its work twice.
#
# Once the original engine is gone, so is the need for this.
module GraphqlExecution
  # Running these a second time would repeat an effect that rolling back the database can't undo
  FIELDS_NOT_TO_REPEAT = ["account_onboarding_link"].freeze

  class << self
    def execute(query, **options)
      return IntercodeSchema.execute(query, **options) unless switched_on_for?([query])

      request = options.merge(query:)
      run([request]) { |engine, (only_request)| [run_one(engine, only_request)] }.first
    end

    def multiplex(requests)
      return IntercodeSchema.multiplex(requests) unless switched_on_for?(requests.pluck(:query))

      run(requests) { |engine, engine_requests| run_many(engine, engine_requests) }
    end

    def next_engine?
      ENV["GRAPHQL_EXECUTION_NEXT"] == "1"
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

    # Whether anything other than the default applies.  Mutations stay on the original engine, along with anything sent
    # in the same batch.
    def switched_on_for?(queries)
      (next_engine? || compare_rate.positive?) && queries.none? { |query| mutation?(query) }
    end

    def run(requests)
      chosen, other = next_engine? ? %i[next legacy] : %i[legacy next]
      return yield(chosen, requests) unless sample?(requests)

      # Executing a query writes to its context, so the second run needs copies made before the first
      copies = requests.map { |request| request.merge(context: request[:context].dup) }
      results = yield(chosen, requests)
      compare(requests, results) { yield(other, copies) }
      results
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

    # Never lets a problem with the second run affect the response
    def compare(requests, results)
      # Anything the second run writes to the database is undone
      other_results = nil
      ActiveRecord::Base.transaction(requires_new: true) do
        other_results = yield.map(&:to_h)
        raise ActiveRecord::Rollback
      end

      requests
        .zip(results, other_results)
        .each { |request, result, other_result| report_differences(request, result.to_h, other_result) }
    rescue StandardError => e
      ErrorReporting.error(e, tags: { graphql_engine_comparison: true })
    end

    # Only says where the results differ, never what they contain, since they hold people's personal information
    def report_differences(request, result, other_result)
      paths = GraphqlResultDifference.paths(result["data"], other_result["data"])
      errors_differ = error_messages(result) != error_messages(other_result)
      return if paths.empty? && !errors_differ

      operation = request[:operation_name].presence || "(unnamed)"
      ErrorReporting.warn(
        "GraphQL execution engines disagree on #{operation}",
        paths: paths.first(20),
        errors_differ:,
        current_user_id: request[:context][:current_user]&.id
      )
    end

    # The new engine can report the same error more times than the original one, which isn't worth hearing about
    def error_messages(result)
      Array(result["errors"]).pluck("message").uniq.sort
    end
  end
end
