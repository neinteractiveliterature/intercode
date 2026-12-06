# frozen_string_literal: true
class Mutations::DeleteCmsNavigationItem < Mutations::BaseMutation
  description "Delete a CMS navigation item."
  field :cms_navigation_item,
        Types::CmsNavigationItemType,
        hash_key: :cms_navigation_item,
        null: false,
        description: "The cms navigation item that was deleted."

  argument :id, ID, required: false, description: "The ID of the CMS navigation item to delete."

  load_and_authorize_cms_model :cms_navigation_items, :id, :destroy

  def resolve(**_args)
    cms_navigation_item.destroy!
    { cms_navigation_item: }
  end
end
