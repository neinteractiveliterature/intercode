# frozen_string_literal: true
class Mutations::DeleteEmailRoute < Mutations::BaseMutation
  description "Delete a email route."
  field :email_route,
        Types::EmailRouteType,
        hash_key: :email_route,
        null: false,
        description: "The email route that was deleted."

  argument :id, ID, required: false, description: "The ID of the email route to delete."

  load_and_authorize_model_with_id EmailRoute, :id, :destroy

  def resolve(**_args)
    email_route.destroy!

    { email_route: }
  end
end
