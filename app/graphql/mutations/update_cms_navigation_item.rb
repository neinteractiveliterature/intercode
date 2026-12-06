# frozen_string_literal: true
class Mutations::UpdateCmsNavigationItem < Mutations::BaseMutation
  description "Update an existing CMS navigation item."
  field :cms_navigation_item,
        Types::CmsNavigationItemType,
        hash_key: :cms_navigation_item,
        null: false,
        description: "The cms navigation item that was updated."

  argument :cms_navigation_item,
           Types::CmsNavigationItemInputType,
           required: false,
           camelize: false,
           description: "The cms navigation item to update."
  argument :id, ID, required: false, description: "The ID of the CMS navigation item to update."

  load_and_authorize_cms_model :cms_navigation_items, :id, :update

  def resolve(**args)
    cms_navigation_item.update!(args[:cms_navigation_item].to_h)
    { cms_navigation_item: }
  end
end
