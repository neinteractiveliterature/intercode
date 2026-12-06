# frozen_string_literal: true
class Mutations::DeleteTicketType < Mutations::BaseMutation
  description "Delete a ticket type."
  graphql_name "DeleteTicketType"

  field :ticket_type,
        Types::TicketTypeType,
        hash_key: :ticket_type,
        null: false,
        description: "The ticket type that was deleted."

  argument :id, ID, required: false, description: "The ID of the ticket type to delete."

  load_and_authorize_model_with_id TicketType, :id, :destroy

  def resolve(**_args)
    if ticket_type.tickets.any?
      return(
        GraphQL::ExecutionError.new(
          "#{ticket_type.description} can't be deleted because \
#{convention.ticket_name.pluralize} have already been purchased using this \
#{convention.ticket_name} type."
        )
      )
    end

    ticket_type.destroy!

    { ticket_type: }
  end
end
