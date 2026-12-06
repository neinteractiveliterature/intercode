# frozen_string_literal: true
class Mutations::AttachImageToEvent < Mutations::BaseMutation
  description "Attach image to event."
  field :attachment,
        Types::ActiveStorageAttachmentType,
        hash_key: :attachment,
        null: false,
        description: "The attached image."
  field :event, Types::EventType, hash_key: :event, null: false, description: "The event that was attached."

  argument :id, ID, required: false, description: "The ID of the image to event to attach."
  argument :signed_blob_id, ID, required: true, description: "The signed ID of the uploaded file."

  load_and_authorize_convention_associated_model :events, :id, :update

  def resolve(signed_blob_id:, **_args)
    blob = ActiveStorage::Blob.find_signed!(signed_blob_id)
    event.images.attach(blob)
    event.save!
    Rails.cache.delete_multi([[event, "short_blurb_html"], [event, "description_html"]])

    attachment = event.images.attachments.find { |att| att.blob_id == blob.id }

    { attachment:, event: }
  end
end
