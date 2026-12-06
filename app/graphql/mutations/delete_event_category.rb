# frozen_string_literal: true
class Mutations::DeleteEventCategory < Mutations::BaseMutation
  description "Delete a event category."
  field :event_category,
        Types::EventCategoryType,
        hash_key: :event_category,
        null: false,
        camelize: false,
        description: "The event category that was deleted."

  argument :id, ID, required: false, description: "The ID of the event category to delete."

  load_and_authorize_convention_associated_model :event_categories, :id, :destroy

  def resolve(**_args)
    event_category.destroy!

    { event_category: }
  end
end
