# frozen_string_literal: true
class Mutations::CreateMaximumEventProvidedTicketsOverride < Mutations::BaseMutation
  description "Create a new maximum event provided tickets override."
  field :maximum_event_provided_tickets_override,
        Types::MaximumEventProvidedTicketsOverrideType,
        hash_key: :maximum_event_provided_tickets_override,
        null: false,
        description: "The override that was created."

  argument :event_id, ID, required: false, camelize: true, description: "The ID of the event."
  argument :override_value,
           Integer,
           required: true,
           camelize: false,
           description: "The number of tickets the event may provide."
  argument :ticket_type_id, ID, required: false, camelize: true, description: "The ID of the ticket type."

  attr_reader :event

  define_authorization_check do |args|
    @event = convention.events.find(args[:event_id])
    policy(MaximumEventProvidedTicketsOverride.new(event:)).create?
  end

  def resolve(**args)
    override =
      event.maximum_event_provided_tickets_overrides.create!(
        ticket_type_id: args[:ticket_type_id],
        override_value: args[:override_value]
      )

    { maximum_event_provided_tickets_override: override }
  end
end
