# frozen_string_literal: true
class Types::OrganizationType < Types::BaseObject
  description "A group that runs one or more conventions"
  field :conventions,
        [Types::ConventionType],
        association_model: Organization,
        null: false,
        description: "The conventions this organization runs"
  field :current_ability_can_manage_access,
        Boolean,
        resolve_each: true,
        null: false,
        description: "Whether you can manage who has access to this organization"
  field :id, ID, null: false, description: "The ID of this organization"
  field :name, String, null: false, description: "The name of this organization"
  field :organization_roles,
        [Types::OrganizationRoleType],
        association_model: Organization,
        null: false,
        camelize: false,
        description: "The roles within this organization"

  each_resolver :current_ability_can_manage_access do |record, context|
    policy_for(context, OrganizationRole.new(organization_id: record.id)).manage?
  end
end
