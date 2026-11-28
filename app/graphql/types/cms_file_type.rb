# frozen_string_literal: true
class Types::CmsFileType < Types::BaseObject
  description "A file uploaded to a CMS site"
  field :current_ability_can_delete,
        Boolean,
        resolve_batch: :batch_current_ability_can_delete,
        null: false,
        description: "Whether you can delete this file"
  field :file,
        Types::ActiveStorageAttachmentType,
        resolve_batch: :batch_file,
        null: false,
        description: "The uploaded file"
  field :id, ID, null: false, description: "The ID of this CMS file"

  source_resolver :file, Sources::ActiveStorageAttachment, CmsFile, :file

  model_permission_resolver :current_ability_can_delete, CmsFile, :destroy, includes: [:parent]
end
