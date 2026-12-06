# frozen_string_literal: true
class Mutations::DeleteRoom < Mutations::BaseMutation
  description "Delete a room."
  field :room, Types::RoomType, hash_key: :room, null: false, description: "The room that was deleted."

  argument :id, ID, required: false, description: "The ID of the room to delete."

  load_and_authorize_convention_associated_model :rooms, :id, :destroy

  def resolve(**_args)
    room.destroy!
    { room: }
  end
end
