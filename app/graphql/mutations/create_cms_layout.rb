# frozen_string_literal: true
class Mutations::CreateCmsLayout < Mutations::BaseMutation
  description "Create a new CMS layout."
  field :cms_layout,
        Types::CmsLayoutType,
        hash_key: :cms_layout,
        null: false,
        description: "The cms layout that was created."

  argument :cms_layout,
           Types::CmsLayoutInputType,
           required: true,
           camelize: false,
           description: "The attributes for the new cms layout."

  authorize_create_cms_model :cms_layouts

  def resolve(**args)
    cms_layout = cms_parent.cms_layouts.create!(args[:cms_layout].to_h)

    { cms_layout: }
  end
end
