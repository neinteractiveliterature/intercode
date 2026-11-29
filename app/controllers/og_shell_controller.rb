# frozen_string_literal: true

# Returns a minimal HTML document with Open Graph meta tags for a given path.
# Intended to be served to crawlers by a CDN edge function; regular browsers
# receive the static SPA shell instead.
class OgShellController < ApplicationController
  include OpenGraphDocument

  skip_before_action :ensure_user_con_profile_exists
  skip_before_action :redirect_if_user_con_profile_needs_update
  skip_before_action :ensure_clickwrap_agreement_accepted

  def show
    render_open_graph_document(params[:path].presence || "/")
  end
end
