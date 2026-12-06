# frozen_string_literal: true
class Mutations::UpdateStaffPosition < Mutations::BaseMutation
  description "Update an existing staff position."
  field :staff_position,
        Types::StaffPositionType,
        hash_key: :staff_position,
        null: false,
        description: "The staff position that was updated."

  argument :id, ID, required: false, description: "The ID of the staff position to update."
  argument :staff_position,
           Types::StaffPositionInputType,
           required: true,
           camelize: false,
           description: "The new attributes for the staff position."

  load_and_authorize_convention_associated_model :staff_positions, :id, :update

  def resolve(**args)
    staff_position.update!(args[:staff_position].to_h)

    { staff_position: }
  end
end
