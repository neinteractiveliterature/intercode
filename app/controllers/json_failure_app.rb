# frozen_string_literal: true
class JSONFailureApp < Devise::FailureApp
  # The frontend's requests get the error as JSON. Only someone opening a page in their browser is sent to sign in,
  # after which Devise brings them back to it.
  def respond
    return redirect if request.get? && request.format.html?

    http_auth
    response.content_type = "application/json"
  end

  def http_auth_body
    { error: i18n_message }.to_json
  end
end
