# frozen_string_literal: true
class Mutations::UpdateCmsContentGroup < Mutations::BaseMutation
  description "Update an existing CMS content group."
  include CmsContentGroupMutation

  field :cms_content_group,
        Types::CmsContentGroupType,
        hash_key: :cms_content_group,
        null: false,
        description: "The cms content group that was updated."
  argument :cms_content_group,
           Types::CmsContentGroupInputType,
           required: true,
           camelize: false,
           description: "The cms content group to update."
  argument :grant_permissions,
           [Types::PermissionInputType],
           required: false,
           camelize: false,
           description: "Permissions to grant."
  argument :id, ID, required: false, description: "The ID of the CMS content group to update."
  argument :revoke_permissions,
           [Types::PermissionInputType],
           required: false,
           camelize: false,
           description: "Permissions to revoke."

  authorize_create_cms_model :cms_content_groups

  def resolve(cms_content_group:, id: nil, grant_permissions: [], revoke_permissions: [])
    content_group = cms_parent.cms_content_groups.find(id)
    content_group.update!(name: cms_content_group.name)
    update_cms_contents(content_group, cms_content_group.contents)

    Types::PermissionInputType
      .load_permission_input_roles(grant_permissions || [])
      .each { |input| Permission.grant(input[:role], content_group, input[:permission]) }

    Types::PermissionInputType
      .load_permission_input_roles(revoke_permissions || [])
      .each { |input| Permission.revoke(input[:role], content_group, input[:permission]) }

    { cms_content_group: content_group }
  end
end
