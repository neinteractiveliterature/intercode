# frozen_string_literal: true
class Mutations::RestoreDroppedEvent < Mutations::BaseMutation
  description "Restore dropped event."
  field :event, Types::EventType, hash_key: :event, null: false, description: "The event that this mutation affected."

  argument :id, ID, required: false, description: "The ID of the restore dropped event to use."

  load_and_authorize_convention_associated_model :events, :id, :restore

  def resolve(**_args)
    RestoreDroppedEventService.new(event:).call!
    { event: }
  end
end
