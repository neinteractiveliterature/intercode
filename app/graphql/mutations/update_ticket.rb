# frozen_string_literal: true
class Mutations::UpdateTicket < Mutations::BaseMutation
  description "Update an existing ticket."
  field :ticket, Types::TicketType, hash_key: :ticket, null: false, description: "The ticket that was updated."

  argument :id, ID, required: false, description: "The ID of the ticket to update."
  argument :ticket, Types::TicketInputType, required: true, description: "The new attributes for the ticket."

  load_and_authorize_convention_associated_model :tickets, :id, :update

  def resolve(**args)
    ticket.update!(args[:ticket].to_h)

    { ticket: }
  end
end
