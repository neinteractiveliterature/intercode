# frozen_string_literal: true
class Mutations::UpdateEmailRoute < Mutations::BaseMutation
  description "Update an existing email route."
  field :email_route,
        Types::EmailRouteType,
        hash_key: :email_route,
        null: false,
        description: "The email route that was updated."

  argument :email_route,
           Types::EmailRouteInputType,
           required: true,
           camelize: false,
           description: "The new attributes for the email route."
  argument :id, ID, required: false, description: "The ID of the email route to update."

  load_and_authorize_model_with_id EmailRoute, :id, :update

  def resolve(**args)
    email_route.update!(args[:email_route].to_h)

    { email_route: }
  end
end
