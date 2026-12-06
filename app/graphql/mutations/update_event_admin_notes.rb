# frozen_string_literal: true
class Mutations::UpdateEventAdminNotes < Mutations::BaseMutation
  description "Update an existing event admin notes."
  field :event, Types::EventType, hash_key: :event, null: false, description: "The event that was updated."

  argument :admin_notes, String, required: true, camelize: false, description: "The admin notes to save."
  argument :id, ID, required: false, description: "The ID of the event admin notes to update."

  load_and_authorize_convention_associated_model :events, :id, :update_admin_notes

  def resolve(**args)
    event.update!(admin_notes: args[:admin_notes])
    { event: }
  end
end
