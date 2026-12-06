# frozen_string_literal: true
class Mutations::DeleteEventProposal < Mutations::BaseMutation
  description "Delete a event proposal."
  field :event_proposal,
        Types::EventProposalType,
        hash_key: :event_proposal,
        null: false,
        description: "The event proposal that was deleted."

  argument :id, ID, required: false, description: "The ID of the event proposal to delete."

  load_and_authorize_convention_associated_model :event_proposals, :id, :destroy

  def resolve(**_args)
    event_proposal.destroy!
    { event_proposal: }
  end
end
