# frozen_string_literal: true
# The app's requests pick their engine in GraphqlExecution, but many tests call IntercodeSchema.execute directly.  This
# sends those queries to the new engine too when GRAPHQL_EXECUTION_NEXT=1, so that CI can run the tests on it.
# Mutations stay on the original engine.  See test/graphql/execution_next_coverage_test.rb.
module ExecutionNextForQueries
  def execute(query_str = nil, **kwargs)
    query = query_str || kwargs[:query]
    return super unless GraphqlExecution.next_engine?
    return super if query.nil? || GraphqlExecution.mutation?(query)

    execute_next(query_str, **kwargs)
  end
end

IntercodeSchema.singleton_class.prepend(ExecutionNextForQueries)
