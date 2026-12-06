# frozen_string_literal: true
class Mutations::CreateEmailRoute < Mutations::BaseMutation
  description "Create a new email route."
  field :email_route,
        Types::EmailRouteType,
        hash_key: :email_route,
        null: false,
        description: "The email route that was created."

  argument :email_route,
           Types::EmailRouteInputType,
           required: true,
           camelize: false,
           description: "The email route to create."

  define_authorization_check { |_args| policy(EmailRoute.new).create? }

  def resolve(**args)
    email_route = EmailRoute.create!(args[:email_route].to_h)

    { email_route: }
  end
end
