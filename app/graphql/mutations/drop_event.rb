# frozen_string_literal: true
class Mutations::DropEvent < Mutations::BaseMutation
  description "Drop event."
  field :event, Types::EventType, hash_key: :event, null: false, description: "The event that this mutation affected."

  argument :id, ID, required: false, description: "The ID of the drop event to use."

  load_and_authorize_convention_associated_model :events, :id, :drop

  def resolve(**_args)
    DropEventService.new(event:).call!
    { event: }
  end
end
