# frozen_string_literal: true
# For Devise controllers whose forms are part of the SPA, which submits them as JSON. Anything else is refused, so that
# Devise never renders a form of its own to show what was wrong.
module JSONSubmissionsOnly
  extend ActiveSupport::Concern

  private

  def require_json_submission
    head :not_acceptable unless request.format.json?
  end
end
