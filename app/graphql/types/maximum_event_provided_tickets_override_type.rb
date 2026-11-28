# frozen_string_literal: true
class Types::MaximumEventProvidedTicketsOverrideType < Types::BaseObject
  description "An event-specific limit on how many tickets of a type the event can provide"
  authorize_record

  field :event,
        Types::EventType,
        association_model: MaximumEventProvidedTicketsOverride,
        null: false,
        description: "The event this limit applies to"
  field :id, ID, null: false, description: "The ID of this override"

  field :ticket_type,
        Types::TicketTypeType,
        association_model: MaximumEventProvidedTicketsOverride,
        null: false,
        description: "The kind of ticket this limit applies to"

  field :override_value, Integer, null: false, description: "The number of tickets the event can provide"
end
