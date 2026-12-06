# frozen_string_literal: true
class Mutations::DeleteCmsLayout < Mutations::BaseMutation
  description "Delete a CMS layout."
  field :cms_layout,
        Types::CmsLayoutType,
        hash_key: :cms_layout,
        null: false,
        description: "The cms layout that was deleted."

  argument :id, ID, required: false, description: "The ID of the CMS layout to delete."

  load_and_authorize_cms_model :cms_layouts, :id, :destroy

  def resolve(**_args)
    cms_layout.destroy!
    { cms_layout: }
  end
end
