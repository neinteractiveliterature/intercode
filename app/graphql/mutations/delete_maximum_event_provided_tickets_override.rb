# frozen_string_literal: true
class Mutations::DeleteMaximumEventProvidedTicketsOverride < Mutations::BaseMutation
  description "Delete a maximum event provided tickets override."
  field :maximum_event_provided_tickets_override,
        Types::MaximumEventProvidedTicketsOverrideType,
        hash_key: :maximum_event_provided_tickets_override,
        null: false,
        description: "The override that was deleted."

  argument :id, ID, required: false, description: "The ID of the maximum event provided tickets override to delete."

  load_and_authorize_model_with_id MaximumEventProvidedTicketsOverride, :id, :destroy

  def resolve(**_args)
    maximum_event_provided_tickets_override.destroy!

    { maximum_event_provided_tickets_override: }
  end
end
