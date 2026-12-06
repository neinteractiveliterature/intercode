# frozen_string_literal: true
class Mutations::SortCmsNavigationItems < Mutations::BaseMutation
  description "Sort cms navigation items."
  field :navigation_items,
        [Types::CmsNavigationItemType],
        hash_key: :navigation_items,
        null: false,
        description: "The CMS navigation items, in their new order."
  argument :sort_items,
           [Mutations::UpdateCmsNavigationItem.input_type],
           required: true,
           camelize: false,
           description: "The items, in their new order."

  def authorized?(sort_items:)
    @navigation_items = CmsNavigationItem.find(sort_items.pluck(:id))
    @navigation_items.each { |navigation_item| self.class.check_authorization(policy(navigation_item), :update) }
    true
  end

  def resolve(sort_items:)
    sort_items.each do |sort_item|
      cms_navigation_item_attrs =
        sort_item[:cms_navigation_item].to_h.symbolize_keys.slice(:position, :navigation_section_id)
      navigation_item = @navigation_items.find { |item| item.id == sort_item[:id].to_i }
      navigation_item.update!(cms_navigation_item_attrs)
    end

    { navigation_items: @navigation_items }
  end
end
