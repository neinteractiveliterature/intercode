# frozen_string_literal: true
class Mutations::RenameCmsFile < Mutations::BaseMutation
  description "Rename cms file."
  field :cms_file, Types::CmsFileType, hash_key: :cms_file, null: false, description: "The cms file that was renamed."

  argument :filename, String, required: true, description: "The new filename."
  argument :id, ID, required: false, description: "The ID of the CMS file to rename."

  load_and_authorize_cms_model :cms_files, :id, :update

  def resolve(**args)
    cms_file.rename_file(args[:filename])

    { cms_file: }
  end
end
