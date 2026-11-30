# frozen_string_literal: true
class AuthenticityTokensController < ApplicationController
  def show
    render json: {
             # Not tied to one form, since "become user" posts to a different URL for every profile
             assumeIdentity: form_authenticity_token,
             graphql: graphql_authenticity_token,
             changePassword: form_authenticity_token(form_options: { action: user_password_path, method: "PUT" }),
             denyAuthorization:
               form_authenticity_token(form_options: { action: deny_oauth_authorization_path, method: "POST" }),
             grantAuthorization:
               form_authenticity_token(form_options: { action: oauth_authorization_path, method: "POST" }),
             railsDirectUploads:
               form_authenticity_token(form_options: { action: rails_direct_uploads_path, method: "POST" }),
             resetPassword: form_authenticity_token(form_options: { action: user_password_path, method: "POST" }),
             signIn: form_authenticity_token(form_options: { action: user_session_path, method: "POST" }),
             signOut: form_authenticity_token(form_options: { action: destroy_user_session_path, method: "DELETE" }),
             signUp: form_authenticity_token(form_options: { action: user_registration_path, method: "POST" }),
             updateUser: form_authenticity_token(form_options: { action: user_registration_path, method: "PATCH" })
           }
  end
end
