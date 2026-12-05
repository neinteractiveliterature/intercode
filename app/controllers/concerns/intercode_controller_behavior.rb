# frozen_string_literal: true
# What every controller in the app does, whether it's one of ours (see ApplicationController) or one of Devise's or
# Doorkeeper's (see WebController).
module IntercodeControllerBehavior # rubocop:disable Metrics/ModuleLength
  extend ActiveSupport::Concern

  # Included here rather than in the `included` block, so that the methods below take precedence over theirs (Pundit
  # has a pundit_user of its own, which knows nothing about OAuth tokens)
  include Pundit::Authorization
  include CmsContentHelpers
  include ProfileSetupWorkflow

  ASSUMED_IDENTITY_SESSION_LOGGING_OMIT_HEADERS = Set.new(%w[Authorization Cookie X-Csrf-Token])

  included do
    # Turn on Rails' built-in CSRF protection (see
    # http://guides.rubyonrails.org/security.html#cross-site-request-forgery-csrf)
    protect_from_forgery
    skip_forgery_protection if: :csrf_exempt_token_request?

    # Make Devise work with Rails 4 strong parameters.  See the method below for details.
    before_action :configure_permitted_parameters, if: :devise_controller?

    # If we're in a convention, use the convention's timezone.
    around_action :use_convention_timezone

    # Log requests from assumed identity sessions
    before_action :log_assumed_identity_request

    # Make sure assumed identities stay on the domain they're supposed to be on
    before_action :ensure_assumed_identity_matches_convention

    # Give the user a profile for this con if they haven't got one
    before_action :ensure_user_con_profile_exists, unless: :devise_controller?

    delegate :cms_parent, :cadmus_renderer, :preload_cms_layout_content, to: :cms_rendering_context

    # Defines what to do if the current user doesn't have access to the page they're
    # trying to view.  Someone opening it in their browser without being logged in is sent
    # to sign in.  Anyone else is thrown back to the root URL.
    rescue_from Pundit::NotAuthorizedError do |error|
      Rails.logger.warn(error.message)

      if !user_signed_in? && request.get? && request.format.html?
        session[:user_return_to] = request.fullpath
        redirect_to new_user_session_path
      else
        redirect_to root_url
      end
    end
  end

  def graphql_authenticity_token
    form_authenticity_token(form_options: { action: graphql_path, method: "POST" })
  end

  def oidc_issuer_url
    issuer = Doorkeeper::OpenidConnect.configuration.issuer
    issuer.respond_to?(:call) ? issuer.call : issuer
  end

  protected

  # A request with an OAuth token needs no CSRF token, but only if the token is still good and belongs to the user the
  # request acts as. A session cookie takes precedence over a token, so otherwise anyone's token, added to a forged
  # request, would turn the protection off while the request acted as the person signed in.
  def csrf_exempt_token_request?
    return false unless doorkeeper_token&.accessible?

    # Not current_user, which would remember the user even after a failed CSRF check has signed them out
    doorkeeper_token.resource_owner_id == warden.authenticate(scope: :user)&.id
  end

  # The frontend's page, for the URLs that Rails serves but the SPA renders: the prebuilt static shell (see
  # StaticSpaShell), which production has, or in development the frontend dev server's page (see FrontendDevServer).
  def render_spa_shell
    if StaticSpaShell.enabled?
      response.headers["Cache-Control"] = "no-cache"
      send_file StaticSpaShell.index_path, type: "text/html", disposition: "inline"
    elsif FrontendDevServer.enabled?
      render_frontend_dev_server_shell
    else
      render plain: "No frontend to serve. Set STATIC_SHELL_DIR, or FRONTEND_DEV_SERVER_PORT in development.",
             status: :service_unavailable
    end
  end

  def render_frontend_dev_server_shell
    if FrontendDevServer.proxied?(request)
      response.headers["Cache-Control"] = "no-cache"
      render body: FrontendDevServer.shell, content_type: "text/html"
    else
      redirect_to FrontendDevServer.url_for(request), allow_other_host: true
    end
  end

  # Lograge's custom_options (see config/initializers/json_logging.rb) reads these keys
  # straight off the process_action.action_controller event payload, so they need to be
  # added here rather than via config.lograge.custom_payload (which nests them instead).
  def append_info_to_payload(payload)
    super
    payload[:request_host] = request.host
    payload[:remote_ip] = request.remote_ip
    payload[:ip] = request.ip
    payload[:user_agent] = request.headers["User-Agent"]
    payload[:x_forwarded_for] = request.headers["X-Forwarded-For"]
    payload[:current_user_id] = current_user&.id
    payload[:assumed_identity_from_profile_id] = assumed_identity_from_profile&.id
  end

  def pundit_user
    @pundit_user ||=
      AuthorizationInfo.new(
        current_user,
        doorkeeper_token,
        assumed_identity_from_profile: assumed_identity_from_profile,
        known_user_con_profiles: [user_con_profile, assumed_identity_from_profile].compact
      )
  end

  # Returns the appropriate Convention object for the domain name of the request.  This relies on
  # the Intercode::FindVirtualHost Rack middleware having already run, since it sets the key
  # "intercode.convention" inside the Rack environment.
  def convention
    @convention ||= request.env["intercode.convention"]
  end

  def user_con_profile
    return unless convention && user_signed_in?
    if defined?(@user_con_profile)
      @user_con_profile
    else
      @user_con_profile = convention.user_con_profiles.find_by(user_id: current_user.id)
    end
  end

  def assumed_identity_from_profile
    return unless session[:assumed_identity_from_profile_id]
    @assumed_identity_from_profile ||= UserConProfile.find(session[:assumed_identity_from_profile_id])
  end

  def assumed_identity_session
    return unless session[:assumed_identity_session_id]
    @assumed_identity_session ||= AssumedIdentitySession.find(session[:assumed_identity_session_id])
  end

  # rubocop:disable-next Lint/NoReturnInBeginEndBlocks, Rails/SkipsModelValidations
  def current_pending_order
    return unless user_con_profile

    @current_pending_order ||=
      begin
        pending_orders = user_con_profile.orders.pending.to_a
        return unless pending_orders.any?

        if pending_orders.size > 1
          # combine orders into one cart
          first_order = pending_orders.pop
          OrderEntry.where(order_id: pending_orders.map(&:id)).update_all(order_id: first_order.id)
          pending_orders.destroy_all
          first_order.reload
        else
          pending_orders.first
        end
      end
  end

  def timezone_for_request
    @timezone_for_request ||=
      if convention&.timezone_mode == "convention_local"
        convention.timezone
      elsif request.headers["X-Intercode-User-Timezone"].present?
        ActiveSupport::TimeZone[request.headers["X-Intercode-User-Timezone"]]
      end
  end

  def use_convention_timezone(&)
    if timezone_for_request
      Notifier.use_timezone(timezone_for_request) { Time.use_zone(timezone_for_request, &) }
    else
      yield
    end
  end

  # Devise is going to do some operations in its controllers that require writing to a
  # User object in the database.  For example, it handles the signup and forgot password
  # forms itself.  So, it needs to know about any special parameters we added onto those
  # forms so that Rails' strong parameters feature won't prevent those from going through.
  #
  # This is where we list all those parameters.  Right now, I've only added ones for
  # the sign_up action, because that's the only place we customized the form, but we might
  # need to add more later if we customize the other Devise forms too.
  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up) do |user|
      user.permit(:email, :password, :password_confirmation, :remember_me, :first_name, :last_name)
    end
    devise_parameter_sanitizer.permit(:account_update) do |user|
      user.permit(:email, :password, :password_confirmation, :current_password, :first_name, :last_name)
    end
  end

  def after_sign_in_path_for(_resource)
    if session[:user_return_to]
      session[:user_return_to]
    elsif request.referer
      begin
        referer_uri = URI(request.referer)
        host_matches =
          %w[scheme host port].all? { |field| request.public_send(field) == referer_uri.public_send(field) }

        host_matches ? request.referer : root_path
      rescue StandardError
        root_path
      end
    else
      root_path
    end
  end

  def log_assumed_identity_request
    return unless current_user && assumed_identity_session

    assumed_identity_session.assumed_identity_request_logs.create!(assumed_identity_request_log_attributes)
  end

  def assumed_identity_request_log_attributes
    {
      controller_name: request.controller_class.name,
      action_name: action_name,
      http_method: request.method,
      url: request.url,
      ip_address: request.ip,
      http_headers:
        request
          .env
          .select { |k, _v| k.start_with? "HTTP_" }
          .transform_keys { |k| k.sub(/^HTTP_/, "").split("_").map(&:capitalize).join("-") }
          .except(*ASSUMED_IDENTITY_SESSION_LOGGING_OMIT_HEADERS),
      http_body: request.raw_post
    }
  end

  def ensure_assumed_identity_matches_convention
    return unless current_user && assumed_identity_from_profile
    return if assumed_identity_from_profile.convention == convention

    domain = assumed_identity_from_profile.convention.domain
    domain << ":#{request.port}"

    redirect_to "#{request.protocol}#{domain}#{request.path}", allow_other_host: true
  end

  def no_cache
    response.headers["Cache-Control"] = "no-cache, no-store, max-age=0, must-revalidate"
    response.headers["Pragma"] = "no-cache"
    response.headers["Expires"] = "Fri, 01 Jan 1990 00:00:00 GMT"
  end

  def devise_or_doorkeeper_controller?
    return true if devise_controller?
    return true if self.class.name.start_with?("Doorkeeper::")
    false
  end
end
