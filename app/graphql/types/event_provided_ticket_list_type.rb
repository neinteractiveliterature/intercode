# frozen_string_literal: true
# The objects of this type are hashes.  execute_next only reads a hash through hash_key:, even where the key matches the
# field name.
# rubocop:disable-next GraphQL/UnnecessaryFieldAlias
class Types::EventProvidedTicketListType < Types::BaseObject
  description "The tickets provided by one event"
  field :provided_by_event,
        Types::EventType,
        hash_key: :provided_by_event,
        null: false,
        description: "The event that provided the tickets"
  field :tickets, [Types::TicketType], hash_key: :tickets, null: false, description: "The tickets it provided"
end
