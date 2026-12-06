# frozen_string_literal: true
class Mutations::UpdateStaffPositionPermissions < Mutations::BaseMutation
  description "Update an existing staff position permissions."
  field :staff_position,
        Types::StaffPositionType,
        hash_key: :staff_position,
        null: false,
        camelize: false,
        description: "The staff position that was updated."
  argument :grant_permissions,
           [Types::PermissionInputType],
           required: true,
           camelize: false,
           description: "Permissions to grant."
  argument :revoke_permissions,
           [Types::PermissionInputType],
           required: true,
           camelize: false,
           description: "Permissions to revoke."
  argument :staff_position_id, ID, required: false, camelize: true, description: "The ID of the staff position."

  attr_reader :staff_position

  define_authorization_check do |args|
    @staff_position = convention.staff_positions.find(args[:staff_position_id])
    policy(Permission.new(role: staff_position)).create?
  end

  def resolve(**args)
    grant_permissions = Types::PermissionInputType.load_permission_input_models(args[:grant_permissions])
    revoke_permissions = Types::PermissionInputType.load_permission_input_models(args[:revoke_permissions])

    grant_permissions.each { |input| Permission.grant(staff_position, input[:model], input[:permission]) }

    revoke_permissions.each { |input| Permission.revoke(staff_position, input[:model], input[:permission]) }

    { staff_position: }
  end
end
