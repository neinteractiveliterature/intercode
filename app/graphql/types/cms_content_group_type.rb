# frozen_string_literal: true
class Types::CmsContentGroupType < Types::BaseObject
  description "A named set of CMS content, used to grant permissions on all of it at once"
  field :contents, [Types::CmsContentType], resolve_each: true, null: false, description: "The content in this group"
  field :current_ability_can_delete,
        Boolean,
        resolve_batch: :batch_current_ability_can_delete,
        null: false,
        description: "Whether you can delete this group"
  # rubocop:disable-next GraphQL/ExtractType
  field :current_ability_can_update,
        Boolean,
        resolve_batch: :batch_current_ability_can_update,
        null: false,
        description: "Whether you can edit this group"
  field :id, ID, null: false, description: "The ID of this content group"
  field :name, String, null: false, description: "The name of this group"
  field :permissions, [Types::PermissionType], null: false, description: "The permissions granted on this group"

  model_permission_resolver :current_ability_can_update, CmsContentGroup, :update

  model_permission_resolver :current_ability_can_delete, CmsContentGroup, :destroy

  each_resolver :contents do |record, _context|
    record.cms_content_group_associations.includes(:content).filter_map(&:content)
  end
end
