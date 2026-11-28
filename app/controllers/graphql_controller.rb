# frozen_string_literal: true

# The routes file is what ultimately gets the Devise methods to exist on ApplicationController (in the devise_for call).
# Loading the GraphqlController::Context class will fail unless we do this explicitly as of Rails 8.
# require Rails.application.root.join("config/routes")

class GraphqlController < ApplicationController
  class Context
    METHODS = {
      current_user: :current_user,
      pundit_user: :pundit_user,
      user_con_profile: :user_con_profile,
      convention: :convention,
      cadmus_renderer: :cadmus_renderer,
      current_pending_order: :current_pending_order,
      assumed_identity_from_profile: :assumed_identity_from_profile,
      verified_request: :verified_request?,
      timezone_for_request: :timezone_for_request
    }.freeze

    METHOD_CACHE = {} # rubocop:disable Style/MutableConstant -- memoizes resolved instance methods

    def initialize(controller, **values)
      @controller = controller
      @values = values
    end

    def key?(key)
      key = key.to_sym
      return true if key == :controller
      return true if METHODS.key?(key)
      @values.key?(key)
    end

    def [](key)
      key = key.to_sym
      if key == :controller
        @controller
      elsif METHODS.key?(key)
        METHOD_CACHE[key] ||= ApplicationController.instance_method(METHODS[key])
        @values[key] ||= METHOD_CACHE[key].bind_call(@controller)
        @values[key]
      else
        @values[key]
      end
    end

    def fetch(key, default = nil)
      raise KeyError unless default || @values.key?(key) || METHODS.key?(key)
      self[key] || default
    end

    def []=(key, value)
      @values[key] = value
    end

    def delete(key)
      @values.delete(key)
    end

    def dup
      Context.new(@controller, **@values.dup)
    end
  end

  # Strip a stale/revoked bearer token before any before_action reads `current_user`,
  # so Devise's Doorkeeper strategy doesn't reject the whole request with 401. We'd
  # rather degrade to an anonymous request and let the SPA notice via the missing
  # `currentUser` and re-auth.
  prepend_before_action :ignore_unacceptable_bearer_token

  skip_before_action :verify_authenticity_token # We're doing this in MutationType.authorized?
  skip_before_action :ensure_user_con_profile_exists
  skip_before_action :redirect_if_user_con_profile_needs_update
  skip_before_action :ensure_clickwrap_agreement_accepted

  # The default ParamsWrapper nests a second copy of the request body under a "graphql" key
  # (named after this controller), since it assumes JSON POST bodies map to a model. We don't
  # have a model here and never read the wrapped copy, so it's just duplicate data in every log line.
  wrap_parameters false

  def execute
    ActiveRecord::Base.transaction do
      result = clean_backtraces(execute_from_params(params))
      render json: result

      is_error =
        case result
        when Array
          result.any? { |query_result| query_result["errors"].present? }
        else
          result["errors"].present?
        end

      raise ActiveRecord::Rollback if is_error
    end
  end

  private

  def ignore_unacceptable_bearer_token
    return unless request.authorization&.start_with?("Bearer ")

    token = Doorkeeper.authenticate(request)
    return if token&.acceptable?(Doorkeeper.configuration.default_scopes)

    request.env.delete("HTTP_AUTHORIZATION")
    # Signal to the SPA that we ignored its bearer so it can refresh and retry
    # — needed when the client's clock skew makes a JWT *look* fresh locally
    # but the server still considers it expired/revoked.
    response.headers["X-Bearer-Token-Rejected"] = "true"
  end

  def execute_from_params(params)
    context = Context.new(self)

    # Apollo sends the queries in an array when batching is enabled. The data ends up in the _json field of the params
    # variable.  See the Apollo Documentation about query batching:
    # https://www.apollographql.com/docs/react/api/link/apollo-link-batch-http/
    if params[:_json]
      queries =
        params[:_json].map do |param|
          query_context = context.dup
          query_context[:set_sentry_transaction_name] = param[:operationName]
          {
            query: param[:query],
            operation_name: param[:operationName],
            variables: ensure_hash(param[:variables]),
            context: query_context
          }
        end
      GraphqlExecution.multiplex(queries)
    else
      context[:set_sentry_transaction_name] = params[:operationName]
      GraphqlExecution.execute(params[:query], operation_name: params[:operationName], variables:, context:)
    end
  end

  def clean_backtraces(result)
    return result.map { |query_result| clean_backtraces(query_result) } if result.is_a?(Array)
    return result if result["errors"].blank?
    return result if Rails.configuration.consider_all_requests_local

    result.merge(
      "errors" =>
        result["errors"].map do |error|
          next error if error["extensions"].blank?
          error.merge("extensions" => error["extensions"].except("backtrace"))
        end
    )
  end

  def variables
    @variables ||= ensure_hash(params[:variables])
  end

  # Handle form data, JSON body, or a blank value
  def ensure_hash(ambiguous_param)
    case ambiguous_param
    when String
      ambiguous_param.present? ? ensure_hash(JSON.parse(ambiguous_param)) : {}
    when Hash, ActionController::Parameters
      ambiguous_param
    when nil
      {}
    else
      raise ArgumentError, "Unexpected parameter: #{ambiguous_param}"
    end
  end

  # Surfaces operation name(s)/variables as their own request-log fields (see
  # config/initializers/json_logging.rb), instead of leaving them buried in the raw params.
  def append_info_to_payload(payload)
    super

    batched_queries = params[:_json]

    if batched_queries.is_a?(Array)
      payload[:graphql_operation_name] = batched_queries.pluck(:operationName)
      payload[:graphql_variables] = batched_queries.map { |query| ensure_hash(query[:variables]) }
    else
      payload[:graphql_operation_name] = params[:operationName]
      payload[:graphql_variables] = variables
    end
  end

  def assumed_identity_request_log_attributes
    super.merge(
      { graphql_operation_name: params[:operationName], graphql_document: params[:query], graphql_variables: variables }
    )
  end
end
