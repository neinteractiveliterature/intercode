# frozen_string_literal: true
class Mutations::DeleteOrganizationRole < Mutations::BaseMutation
  description "Delete a organization role."
  argument :id, ID, required: false, description: "The ID of the organization role to delete."

  load_and_authorize_model_with_id OrganizationRole, :id, :destroy

  def resolve(**)
    organization_role.destroy!
    {}
  end
end
