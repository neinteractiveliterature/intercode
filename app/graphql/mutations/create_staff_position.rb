# frozen_string_literal: true
class Mutations::CreateStaffPosition < Mutations::BaseMutation
  description "Create a new staff position."
  field :staff_position,
        Types::StaffPositionType,
        hash_key: :staff_position,
        null: false,
        description: "The staff position that was created."

  argument :staff_position,
           Types::StaffPositionInputType,
           required: true,
           camelize: false,
           description: "The staff position to create."

  authorize_create_convention_associated_model :staff_positions

  def resolve(**args)
    staff_position = convention.staff_positions.create!(args[:staff_position].to_h)
    { staff_position: }
  end
end
