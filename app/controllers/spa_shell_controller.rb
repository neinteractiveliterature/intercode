# frozen_string_literal: true

# The SPA fallback route: every path Rails doesn't otherwise handle. Browsers get the frontend's page (see
# render_spa_shell). With a static shell (see StaticSpaShell), crawlers get the same Open Graph document as /og-shell
# instead, since a static page can't carry per-resource metadata; the response then depends on the user agent, so it is
# marked Vary: User-Agent and not cached by shared caches. The redirects for profile setup and clickwrap agreements are
# left to the app.
class SpaShellController < ApplicationController
  include OpenGraphDocument

  skip_before_action :ensure_user_con_profile_exists
  skip_before_action :redirect_if_user_con_profile_needs_update
  skip_before_action :ensure_clickwrap_agreement_accepted

  def show
    return render_spa_shell unless StaticSpaShell.enabled?

    response.headers["Vary"] = "User-Agent"
    return render_spa_shell unless StaticSpaShell.crawler?(request.user_agent)

    response.headers["Cache-Control"] = "max-age=0, private"
    render_open_graph_document(request.path)
  end
end
