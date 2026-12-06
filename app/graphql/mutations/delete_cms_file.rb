# frozen_string_literal: true
class Mutations::DeleteCmsFile < Mutations::BaseMutation
  description "Delete a CMS file."
  field :cms_file, Types::CmsFileType, hash_key: :cms_file, null: false, description: "The cms file that was deleted."

  argument :id, ID, required: false, description: "The ID of the CMS file to delete."

  load_and_authorize_cms_model :cms_files, :id, :destroy

  def resolve(**_args)
    cms_file.file.purge_later
    cms_file.destroy!
    { cms_file: }
  end
end
