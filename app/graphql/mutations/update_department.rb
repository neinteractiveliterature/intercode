# frozen_string_literal: true
class Mutations::UpdateDepartment < Mutations::BaseMutation
  description "Update an existing department."

  field :department,
        Types::DepartmentType,
        hash_key: :department,
        null: false,
        description: "The department that was updated."

  argument :department,
           Types::DepartmentInputType,
           required: true,
           description: "The new attributes for the department."
  argument :id, ID, required: false, description: "The ID of the department to update."

  load_and_authorize_convention_associated_model :departments, :id, :update

  def resolve(**args)
    department.update!(args[:department].to_h)

    { department: }
  end
end
