# frozen_string_literal: true
class Mutations::DeleteTicket < Mutations::BaseMutation
  description "Delete a ticket."
  field :ticket, Types::TicketType, hash_key: :ticket, null: false, description: "The ticket that was deleted."

  argument :id, ID, required: false, description: "The ID of the ticket to delete."
  argument :refund, Boolean, required: false, description: "If true, refund payment for this."

  load_and_authorize_convention_associated_model :tickets, :id, :destroy

  def resolve(**args)
    DeleteTicketService.new(ticket:, refund: args[:refund], whodunit: current_user).call!

    { ticket: }
  end
end
