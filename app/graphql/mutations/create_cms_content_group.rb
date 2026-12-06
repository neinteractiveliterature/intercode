# frozen_string_literal: true
class Mutations::CreateCmsContentGroup < Mutations::BaseMutation
  description "Create a new CMS content group."
  include CmsContentGroupMutation

  field :cms_content_group,
        Types::CmsContentGroupType,
        hash_key: :cms_content_group,
        null: false,
        description: "The cms content group that was created."
  argument :cms_content_group,
           Types::CmsContentGroupInputType,
           required: true,
           camelize: false,
           description: "The attributes for the new cms content group."
  argument :permissions, [Types::PermissionInputType], required: false, description: "The permissions to set."

  authorize_create_cms_model :cms_content_groups

  def resolve(cms_content_group:, permissions: [])
    content_group = cms_parent.cms_content_groups.create!(name: cms_content_group.name)
    update_cms_contents(content_group, cms_content_group.contents)

    Types::PermissionInputType
      .load_permission_input_roles(permissions || [])
      .each { |input| Permission.grant(input[:role], content_group, input[:permission]) }

    { cms_content_group: content_group }
  end
end
