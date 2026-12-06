# frozen_string_literal: true
class Mutations::UpdateEventCategory < Mutations::BaseMutation
  description "Update an existing event category."
  field :event_category,
        Types::EventCategoryType,
        hash_key: :event_category,
        null: false,
        camelize: false,
        description: "The event category that was updated."

  argument :event_category,
           Types::EventCategoryInputType,
           required: true,
           camelize: false,
           description: "The new attributes for the event category."
  argument :id, ID, required: false, description: "The ID of the event category to update."

  load_and_authorize_convention_associated_model :event_categories, :id, :update

  def resolve(**args)
    event_category.update!(args[:event_category].to_h)

    { event_category: }
  end
end
