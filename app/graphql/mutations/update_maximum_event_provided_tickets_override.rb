# frozen_string_literal: true
class Mutations::UpdateMaximumEventProvidedTicketsOverride < Mutations::BaseMutation
  description "Update an existing maximum event provided tickets override."
  field :maximum_event_provided_tickets_override,
        Types::MaximumEventProvidedTicketsOverrideType,
        hash_key: :maximum_event_provided_tickets_override,
        null: false,
        description: "The override that was updated."

  argument :id, ID, required: false, description: "The ID of the maximum event provided tickets override to update."
  argument :override_value,
           Integer,
           required: true,
           camelize: false,
           description: "The number of tickets the event may provide."

  load_and_authorize_model_with_id MaximumEventProvidedTicketsOverride, :id, :update

  def resolve(**args)
    maximum_event_provided_tickets_override.update!(override_value: args[:override_value])

    { maximum_event_provided_tickets_override: }
  end
end
