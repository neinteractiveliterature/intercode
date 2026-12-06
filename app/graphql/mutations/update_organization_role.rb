# frozen_string_literal: true
class Mutations::UpdateOrganizationRole < Mutations::BaseMutation
  description "Update an existing organization role."
  field :organization_role,
        Types::OrganizationRoleType,
        hash_key: :organization_role,
        null: false,
        description: "The organization role that was updated."

  argument :add_permissions,
           [Types::PermissionInputType],
           required: false,
           camelize: false,
           description: "Permissions to add."
  argument :add_user_ids, [ID], required: false, camelize: true, description: "The IDs of users to add."
  argument :id, ID, required: false, description: "The ID of the organization role to update."
  argument :organization_role,
           Types::OrganizationRoleInputType,
           required: true,
           camelize: false,
           description: "The new attributes for the organization role."
  argument :remove_permission_ids,
           [ID],
           required: false,
           camelize: true,
           description: "The IDs of permissions to remove."
  argument :remove_user_ids, [ID], required: false, camelize: true, description: "The IDs of users to remove."

  load_and_authorize_model_with_id OrganizationRole, :id, :update

  def resolve(**args)
    organization_role.update!(
      user_ids: organization_role.user_ids + args[:add_user_ids] - args[:remove_user_ids],
      **args[:organization_role].to_h
    )
    args[:add_permissions].each { |permission| organization_role.permissions.create!(permission.to_h) }
    organization_role.permissions.where(id: args[:remove_permission_ids]).destroy_all

    # not sure why, but if I don't do this it seems like permissions get returned twice
    organization_role.reload

    { organization_role: }
  end
end
