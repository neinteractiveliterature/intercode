# frozen_string_literal: true
class Mutations::DeleteDepartment < Mutations::BaseMutation
  description "Delete a department."

  field :department,
        Types::DepartmentType,
        hash_key: :department,
        null: false,
        description: "The department that was deleted."

  argument :id, ID, required: false, description: "The ID of the department to delete."

  load_and_authorize_convention_associated_model :departments, :id, :destroy

  def resolve(**_args)
    department.destroy!

    { department: }
  end
end
