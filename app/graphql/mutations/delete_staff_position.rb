# frozen_string_literal: true
class Mutations::DeleteStaffPosition < Mutations::BaseMutation
  description "Delete a staff position."
  field :staff_position,
        Types::StaffPositionType,
        hash_key: :staff_position,
        null: false,
        description: "The staff position that was deleted."

  argument :id, ID, required: false, description: "The ID of the staff position to delete."

  load_and_authorize_convention_associated_model :staff_positions, :id, :destroy

  def resolve(**_args)
    staff_position.destroy!

    { staff_position: }
  end
end
