# frozen_string_literal: true
# Scales the ECS services the app runs as by changing how many tasks each one wants; the cluster's capacity provider
# adds and removes instances to fit them. Every task in a service is the same size, so the instance types that the
# autoscaler asks for are added together.
class HostingServiceAdapters::Ecs < HostingServiceAdapters::Base
  # The environment variable naming the service that runs each group
  SERVICE_ENV_VARS = { web: "ECS_WEB_SERVICE", worker: "ECS_WORKER_SERVICE" }.freeze

  # ECS only tells us how many tasks a service wants, so that's how many instances there are
  class Task < HostingServiceAdapters::Instance
  end

  def applicable?
    ["ECS_CLUSTER", *SERVICE_ENV_VARS.values].all? { |name| ENV[name].present? }
  end

  def instances_state
    @instances_state ||=
      HostingServiceAdapters::InstancesState.new(
        instances: desired_counts.flat_map { |group, count| Array.new(count) { Task.new(group:, type: :small) } }
      )
  end

  def apply_instance_counts(target_counts)
    target_counts
      .group_by { |target| target[:group] }
      .each { |group, targets| update_instance_group(group:, type: nil, count: targets.sum { |t| t[:count] }) }

    instances_state
  end

  def update_instance_group(group:, count:, **)
    current_count = desired_counts.fetch(group)
    return if current_count == count

    service = service_name(group)
    Rails.logger.info "Scaling ECS service #{service} from #{current_count} to #{count} task(s)"
    client.update_service(cluster:, service:, desired_count: count)
    invalidate_state
  end

  private

  def invalidate_state
    @desired_counts = nil
    @instances_state = nil
  end

  def desired_counts
    @desired_counts ||=
      begin
        response = client.describe_services(cluster:, services: SERVICE_ENV_VARS.keys.map { |g| service_name(g) })
        counts_by_name = response.services.to_h { |service| [service.service_name, service.desired_count] }
        SERVICE_ENV_VARS.keys.index_with { |group| counts_by_name.fetch(service_name(group)) }
      end
  end

  def cluster
    ENV.fetch("ECS_CLUSTER")
  end

  def service_name(group)
    ENV.fetch(SERVICE_ENV_VARS.fetch(group))
  end

  def client
    @client ||= Aws::ECS::Client.new(**client_options)
  end

  # The app's AWS_ACCESS_KEY_ID, which the SDK would otherwise use, isn't allowed to manage ECS. The task role is.
  def client_options
    return {} if ENV["AWS_CONTAINER_CREDENTIALS_RELATIVE_URI"].blank?

    { credentials: Aws::ECSCredentials.new }
  end
end
