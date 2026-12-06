# frozen_string_literal: true
class Mutations::UpdateEventProposalAdminNotes < Mutations::BaseMutation
  description "Update an existing event proposal admin notes."
  field :event_proposal,
        Types::EventProposalType,
        hash_key: :event_proposal,
        null: false,
        camelize: false,
        description: "The event proposal that was updated."

  argument :admin_notes, String, required: true, camelize: false, description: "The admin notes to save."
  argument :id, ID, required: false, description: "The ID of the event proposal admin notes to update."

  load_and_authorize_convention_associated_model :event_proposals, :id, :update_admin_notes

  def resolve(**args)
    event_proposal.update!(admin_notes: args[:admin_notes])

    { event_proposal: }
  end
end
