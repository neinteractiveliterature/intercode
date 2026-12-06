# frozen_string_literal: true
class Mutations::UpdateRoom < Mutations::BaseMutation
  description "Update an existing room."
  field :room, Types::RoomType, hash_key: :room, null: false, description: "The room that was updated."

  argument :id, ID, required: false, description: "The ID of the room to update."
  argument :room, Types::RoomInputType, required: true, description: "The new attributes for the room."

  load_and_authorize_convention_associated_model :rooms, :id, :update

  def resolve(**args)
    room.update!(args[:room].to_h)

    { room: }
  end
end
