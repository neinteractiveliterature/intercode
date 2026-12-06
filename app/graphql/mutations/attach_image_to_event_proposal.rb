# frozen_string_literal: true
class Mutations::AttachImageToEventProposal < Mutations::BaseMutation
  description "Attach image to event proposal."
  field :attachment,
        Types::ActiveStorageAttachmentType,
        hash_key: :attachment,
        null: false,
        description: "The attached image."
  field :event_proposal,
        Types::EventProposalType,
        hash_key: :event_proposal,
        null: false,
        description: "The event proposal that was attached."

  argument :id, ID, required: false, description: "The ID of the image to event proposal to attach."
  argument :signed_blob_id, ID, required: true, description: "The signed ID of the uploaded file."

  load_and_authorize_convention_associated_model :event_proposals, :id, :update

  def resolve(signed_blob_id:, **_args)
    blob = ActiveStorage::Blob.find_signed!(signed_blob_id)
    event_proposal.images.attach(blob)
    event_proposal.save!

    attachment = event_proposal.images.attachments.find { |att| att.blob_id == blob.id }

    { attachment:, event_proposal: }
  end
end
