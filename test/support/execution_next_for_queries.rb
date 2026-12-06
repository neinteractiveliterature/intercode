# frozen_string_literal: true
# The app's requests pick their engine in GraphqlExecution, but many tests call IntercodeSchema.execute directly.  This
# sends those queries to the new engine too when GRAPHQL_EXECUTION_NEXT=1, and mutations when
# GRAPHQL_EXECUTION_NEXT_MUTATIONS=1, so that CI can run the tests on it.  See
# test/graphql/execution_next_coverage_test.rb.
module ExecutionNextForQueries
  def execute(query_str = nil, **kwargs)
    query = query_str || kwargs[:query]
    return super if query.nil?

    use_next = GraphqlExecution.mutation?(query) ? GraphqlExecution.next_mutations? : GraphqlExecution.next_engine?
    return super unless use_next

    execute_next(query_str, **kwargs)
  end
end

IntercodeSchema.singleton_class.prepend(ExecutionNextForQueries)
