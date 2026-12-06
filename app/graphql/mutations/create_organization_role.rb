# frozen_string_literal: true
class Mutations::CreateOrganizationRole < Mutations::BaseMutation
  description "Create a new organization role."
  field :organization_role,
        Types::OrganizationRoleType,
        hash_key: :organization_role,
        null: false,
        description: "The organization role that was created."

  argument :organization_id, ID, required: false, camelize: true, description: "The ID of the organization."
  argument :organization_role,
           Types::OrganizationRoleInputType,
           required: true,
           camelize: false,
           description: "The organization role to create."
  argument :permissions, [Types::PermissionInputType], required: true, description: "The permissions to set."
  argument :user_ids, [ID], required: false, camelize: true, description: "The IDs of the users."

  attr_reader :organization

  define_authorization_check do |args|
    @organization = Organization.find(args[:organization_id])
    policy(OrganizationRole.new(organization:)).create?
  end

  def resolve(**args)
    new_role = organization.organization_roles.create!(args[:organization_role].to_h)
    new_role.update!(user_ids: args[:user_ids])
    args[:permissions].each { |permission| new_role.permissions.create!(permission.to_h) }

    # not sure why, but if I don't do this it seems like permissions get returned twice
    new_role.reload

    { organization_role: new_role }
  end
end
