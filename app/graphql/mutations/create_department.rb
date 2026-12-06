# frozen_string_literal: true
class Mutations::CreateDepartment < Mutations::BaseMutation
  description "Create a new department."

  field :department,
        Types::DepartmentType,
        hash_key: :department,
        null: false,
        description: "The department that was created."

  argument :department, Types::DepartmentInputType, required: true, description: "The department to create."

  authorize_create_convention_associated_model :departments

  def resolve(**args)
    department = convention.departments.create!(args[:department].to_h)

    { department: }
  end
end
