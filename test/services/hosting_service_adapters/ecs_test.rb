# frozen_string_literal: true
require "test_helper"

class HostingServiceAdapters::EcsTest < ActiveSupport::TestCase
  Ecs = HostingServiceAdapters::Ecs
  ENV_VARS = %w[ECS_CLUSTER ECS_WEB_SERVICE ECS_WORKER_SERVICE].freeze

  setup do
    @original_env = ENV.to_h.slice(*ENV_VARS)
    ENV["ECS_CLUSTER"] = "test-cluster"
    ENV["ECS_WEB_SERVICE"] = "test-web"
    ENV["ECS_WORKER_SERVICE"] = "test-worker"
  end

  teardown do
    ENV_VARS.each { |name| ENV.delete(name) }
    @original_env.each { |name, value| ENV[name] = value }
  end

  let(:desired_counts) { { "test-web" => 2, "test-worker" => 1 } }
  let(:client) do
    client = Aws::ECS::Client.new(stub_responses: true)
    client.stub_responses(
      :describe_services,
      lambda do |context|
        {
          services:
            context.params[:services].map { |name| { service_name: name, desired_count: desired_counts.fetch(name) } }
        }
      end
    )
    client.stub_responses(
      :update_service,
      lambda do |context|
        desired_counts[context.params[:service]] = context.params[:desired_count]
        {}
      end
    )
    client
  end
  let(:adapter) { Ecs.new }

  def with_stubbed_client(&)
    adapter.stub(:client, client, &)
  end

  def updates
    client.api_requests.select { |request| request[:operation_name] == :update_service }.pluck(:params)
  end

  describe "#applicable?" do
    it "is true when the cluster and both services are named" do
      assert_predicate adapter, :applicable?
    end

    it "is false when any of them is missing" do
      ENV_VARS.each do |name|
        value = ENV.delete(name)
        assert_not_predicate Ecs.new, :applicable?, "expected not to apply without #{name}"
        ENV[name] = value
      end
    end
  end

  describe "#instances_state" do
    it "has one instance for each task a service wants" do
      with_stubbed_client do
        assert_equal 2, adapter.instances_state.find_instances(group: :web).size
        assert_equal 1, adapter.instances_state.find_instances(group: :worker).size
        assert_empty adapter.instances_state.find_instances(group: :web, type: :large)
      end
    end
  end

  describe "#apply_instance_counts" do
    it "adds together the instance types asked for in each group" do
      with_stubbed_client do
        state =
          adapter.apply_instance_counts(
            [
              { group: :web, type: :medium, count: 3 },
              { group: :worker, type: :large, count: 2 },
              { group: :web, type: :large, count: 1 }
            ]
          )

        assert_equal 4, state.find_instances(group: :web).size
        assert_equal 2, state.find_instances(group: :worker).size
      end

      assert_equal(
        [
          { cluster: "test-cluster", service: "test-web", desired_count: 4 },
          { cluster: "test-cluster", service: "test-worker", desired_count: 2 }
        ],
        updates
      )
    end

    it "leaves services that already want the right number of tasks alone" do
      with_stubbed_client do
        adapter.apply_instance_counts(
          [{ group: :web, type: :small, count: 2 }, { group: :worker, type: :small, count: 1 }]
        )
      end

      assert_empty updates
    end
  end
end
