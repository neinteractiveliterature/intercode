# frozen_string_literal: true
class Mutations::CreateEventCategory < Mutations::BaseMutation
  description "Create a new event category."
  field :event_category,
        Types::EventCategoryType,
        hash_key: :event_category,
        null: false,
        description: "The event category that was created."

  argument :event_category,
           Types::EventCategoryInputType,
           required: true,
           camelize: false,
           description: "The event category to create."

  authorize_create_convention_associated_model :event_categories

  def resolve(event_category:)
    attrs = event_category.to_h
    event_category_model = context[:convention].event_categories.create!(attrs)
    { event_category: event_category_model }
  end
end
