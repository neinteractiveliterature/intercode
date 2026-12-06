# frozen_string_literal: true
class Mutations::SubmitEventProposal < Mutations::BaseMutation
  description "Submit event proposal."
  field :event_proposal,
        Types::EventProposalType,
        hash_key: :event_proposal,
        null: false,
        description: "The event proposal that this mutation affected."

  argument :id, ID, required: false, description: "The ID of the submit event proposal to use."

  load_and_authorize_convention_associated_model :event_proposals, :id, :submit

  def resolve(**_args)
    if event_proposal.status == "draft"
      event_proposal.update!(status: "proposed", submitted_at: Time.zone.now)
      EventProposals::NewProposalNotifier.new(event_proposal:, triggering_user: current_user).deliver_later(
        wait: 5.seconds
      )
      EventProposals::ProposalSubmitConfirmationNotifier.new(
        event_proposal:,
        triggering_user: current_user
      ).deliver_later(wait: 5.seconds)
    end

    { event_proposal: }
  end
end
