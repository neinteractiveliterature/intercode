# frozen_string_literal: true
require "test_helper"

class GraphqlExecutionTest < ActiveSupport::TestCase
  SWITCHES = %w[GRAPHQL_EXECUTION_NEXT GRAPHQL_EXECUTION_NEXT_MUTATIONS GRAPHQL_EXECUTION_COMPARE_RATE].freeze
  QUERY = "query ConventionName { conventionByRequestHost { name } }"

  let(:convention) { create(:convention, name: "Testcon") }

  def context
    ActiveSupport::TestCase::TestGraphqlContext.new(convention:, pundit_user: AuthorizationInfo.cast(nil))
  end

  def with_env(values, &)
    original = ENV.to_h.slice(*SWITCHES)
    SWITCHES.each { |name| ENV.delete(name) }
    ENV.update(values)
    yield
  ensure
    SWITCHES.each { |name| ENV.delete(name) }
    ENV.update(original)
  end

  # The names of the engine entry points that run while the block does
  def engines_used(&)
    used = []
    trace =
      TracePoint.new(:call) do |point|
        next unless point.method_id == :run_all
        used << (point.self == GraphQL::Execution::Next ? :next : :legacy)
      end
    trace.enable(&)
    used
  end

  def run_query(query = QUERY)
    GraphqlExecution.execute(query, context:, operation_name: nil, variables: {})
  end

  def warnings_while(&)
    warnings = []
    ErrorReporting.stub(:warn, ->(message, **extra) { warnings << [message, extra] }, &)
    warnings
  end

  it "uses the original engine by default" do
    with_env({}) { assert_equal([:legacy], engines_used { run_query }) }
  end

  it "uses the new engine for queries when it's switched on" do
    with_env({ "GRAPHQL_EXECUTION_NEXT" => "1" }) do
      result = nil
      assert_equal([:next], engines_used { result = run_query })
      assert_equal "Testcon", result.dig("data", "conventionByRequestHost", "name")
    end
  end

  it "switches a batch of queries too" do
    requests = Array.new(2) { { query: QUERY, context:, variables: {} } }

    with_env({ "GRAPHQL_EXECUTION_NEXT" => "1" }) do
      results = nil
      assert_equal([:next], engines_used { results = GraphqlExecution.multiplex(requests) })
      assert_equal(%w[Testcon Testcon], results.map { |result| result.dig("data", "conventionByRequestHost", "name") })
    end
  end

  it "keeps mutations on the original engine unless they're switched on, and doesn't run them twice" do
    mutation = "mutation { __typename }"

    with_env({ "GRAPHQL_EXECUTION_NEXT" => "1", "GRAPHQL_EXECUTION_COMPARE_RATE" => "1" }) do
      assert_equal([:legacy], engines_used { run_query(mutation) })
    end
  end

  it "runs mutations on the new engine when they're switched on, without comparing them" do
    mutation = "mutation { __typename }"

    with_env({ "GRAPHQL_EXECUTION_NEXT_MUTATIONS" => "1", "GRAPHQL_EXECUTION_COMPARE_RATE" => "1" }) do
      assert_equal([:next], engines_used { run_query(mutation) })
      assert_empty(comparisons_logged { run_query(mutation) })
    end
  end

  it "doesn't let the mutation switch change how queries run" do
    with_env({ "GRAPHQL_EXECUTION_NEXT_MUTATIONS" => "1" }) { assert_equal([:legacy], engines_used { run_query }) }
  end

  it "switches a batch with a mutation in it" do
    requests = [QUERY, "mutation { __typename }"].map { |query| { query:, context:, variables: {} } }

    with_env({}) { assert_equal([:legacy], engines_used { GraphqlExecution.multiplex(requests) }) }
    with_env({ "GRAPHQL_EXECUTION_NEXT_MUTATIONS" => "1" }) do
      assert_equal([:next], engines_used { GraphqlExecution.multiplex(requests) })
    end
  end

  # The comparison log lines written while the block runs
  def comparisons_logged(&)
    output = StringIO.new
    original = Rails.logger
    Rails.logger = ActiveSupport::Logger.new(output)
    yield
    output.string.lines.grep(/graphql_engine_comparison/).map { |line| JSON.parse(line[line.index("{")..]) }
  ensure
    Rails.logger = original
  end

  it "logs each comparison, without response values" do
    with_env({ "GRAPHQL_EXECUTION_COMPARE_RATE" => "1" }) do
      logged = comparisons_logged { run_query }.sole

      assert_equal ["(unnamed)"], logged["operations"]
      assert_equal true, logged["matched"]
      assert_equal "legacy", logged["served_by"]
      assert_operator logged["legacy_ms"], :>, 0
      assert_operator logged["next_ms"], :>, 0
      assert_not_includes logged.to_json, "Testcon"
    end
  end

  it "logs nothing for a query that isn't sampled" do
    with_env({ "GRAPHQL_EXECUTION_NEXT" => "1" }) { assert_empty(comparisons_logged { run_query }) }
  end

  it "runs both engines for a sampled query, and says nothing when they agree" do
    with_env({ "GRAPHQL_EXECUTION_COMPARE_RATE" => "1" }) do
      used = nil
      warnings = warnings_while { used = engines_used { run_query } }

      assert_equal %i[legacy next], used
      assert_empty warnings
    end
  end

  it "doesn't repeat fields whose effects can't be undone" do
    query = "{ conventionByRequestHost { stripe_account { account_onboarding_link(base_url: \"https://x.test\") } } }"

    with_env({ "GRAPHQL_EXECUTION_COMPARE_RATE" => "1" }) { assert_equal([:legacy], engines_used { run_query(query) }) }
  end

  it "reports where the engines differ, without the values" do
    different = ->(*, **) { { "data" => { "conventionByRequestHost" => { "name" => "Secret" } } } }

    with_env({ "GRAPHQL_EXECUTION_COMPARE_RATE" => "1" }) do
      result = nil
      warnings = nil
      logged =
        comparisons_logged do
          warnings = IntercodeSchema.stub(:execute_next, different) { warnings_while { result = run_query } }
        end

      assert_equal false, logged.sole["matched"]
      assert_equal "Testcon", result.dig("data", "conventionByRequestHost", "name")
      message, extra = warnings.sole
      assert_equal "GraphQL execution engines disagree on (unnamed)", message
      assert_equal ["conventionByRequestHost.name"], extra[:paths]
      assert_not_includes warnings.inspect, "Secret"
    end
  end

  it "responds normally if the second run fails, and undoes what it wrote" do
    failing =
      lambda do |*, **|
        create(:convention, name: "Written by the second run")
        raise "boom"
      end

    with_env({ "GRAPHQL_EXECUTION_COMPARE_RATE" => "1" }) do
      errors = []
      result = nil
      logged =
        comparisons_logged do
          ErrorReporting.stub(:error, ->(error, **) { errors << error.message }) do
            IntercodeSchema.stub(:execute_next, failing) { result = run_query }
          end
        end

      assert_nil logged.sole.fetch("matched")

      assert_equal "Testcon", result.dig("data", "conventionByRequestHost", "name")
      assert_equal ["boom"], errors
      assert_not Convention.exists?(name: "Written by the second run")
    end
  end

  it "ignores the order of lists when comparing" do
    assert_empty GraphqlResultDifference.paths(
                   { "a" => [{ "id" => 1 }, { "id" => 2 }] },
                   { "a" => [{ "id" => 2 }, { "id" => 1 }] }
                 )
    assert_equal ["a[].id"], GraphqlResultDifference.paths({ "a" => [{ "id" => 1 }] }, { "a" => [{ "id" => 3 }] })
    assert_equal ["a"], GraphqlResultDifference.paths({ "a" => [1] }, { "a" => [1, 2] })
  end
end
