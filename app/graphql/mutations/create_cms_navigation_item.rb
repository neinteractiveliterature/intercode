# frozen_string_literal: true
class Mutations::CreateCmsNavigationItem < Mutations::BaseMutation
  description "Create a new CMS navigation item."
  field :cms_navigation_item,
        Types::CmsNavigationItemType,
        hash_key: :cms_navigation_item,
        null: false,
        description: "The cms navigation item that was created."

  argument :cms_navigation_item,
           Types::CmsNavigationItemInputType,
           required: true,
           camelize: false,
           description: "The attributes for the new cms navigation item."

  authorize_create_cms_model :cms_navigation_items

  def resolve(**args)
    cms_navigation_item_attrs = args[:cms_navigation_item].to_h.merge(parent: convention)
    cms_navigation_item = CmsNavigationItem.create!(cms_navigation_item_attrs)
    { cms_navigation_item: }
  end
end
