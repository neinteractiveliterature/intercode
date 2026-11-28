# frozen_string_literal: true
# The objects of this type are hashes.  execute_next only reads a hash through hash_key:, even where the key matches the
# field name.
# rubocop:disable-next GraphQL/UnnecessaryFieldAlias
class Types::TicketCountByTypeAndPaymentAmountType < Types::BaseObject
  description "How many tickets of a type were sold at a particular price"
  field :count, Integer, hash_key: :count, null: false, description: "The number of tickets"
  field :payment_amount,
        Types::MoneyType,
        hash_key: :payment_amount,
        null: false,
        description: "The price paid for each"
  field :ticket_type,
        Types::TicketTypeType,
        resolve_batch: :batch_ticket_type,
        null: false,
        description: "The kind of ticket"

  batch_resolver :ticket_type do |rows, context|
    context.dataload_all(Sources::ModelById, TicketType, rows.pluck(:ticket_type_id))
  end
end
