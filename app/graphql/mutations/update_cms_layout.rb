# frozen_string_literal: true
class Mutations::UpdateCmsLayout < Mutations::BaseMutation
  description "Update an existing CMS layout."
  field :cms_layout,
        Types::CmsLayoutType,
        hash_key: :cms_layout,
        null: false,
        description: "The cms layout that was updated."

  argument :cms_layout,
           Types::CmsLayoutInputType,
           required: true,
           camelize: false,
           description: "The cms layout to update."
  argument :id, ID, required: false, description: "The ID of the CMS layout to update."

  load_and_authorize_cms_model :cms_layouts, :id, :update

  def resolve(**args)
    cms_layout.update!(args[:cms_layout].to_h)

    { cms_layout: }
  end
end
