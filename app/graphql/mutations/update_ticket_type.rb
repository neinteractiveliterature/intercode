# frozen_string_literal: true
class Mutations::UpdateTicketType < Mutations::BaseMutation
  description "Update an existing ticket type."
  graphql_name "UpdateTicketType"

  field :ticket_type,
        Types::TicketTypeType,
        hash_key: :ticket_type,
        null: false,
        description: "The ticket type that was updated."

  argument :id, ID, required: false, description: "The ID of the ticket type to update."
  argument :ticket_type,
           Types::TicketTypeInputType,
           required: true,
           camelize: false,
           description: "The new attributes for the ticket type."

  load_and_authorize_model_with_id TicketType, :id, :update

  def resolve(**args)
    ticket_type.update!(args[:ticket_type].to_h)

    { ticket_type: }
  end
end
