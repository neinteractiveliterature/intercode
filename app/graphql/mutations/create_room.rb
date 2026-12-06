# frozen_string_literal: true
class Mutations::CreateRoom < Mutations::BaseMutation
  description "Create a new room."
  field :room, Types::RoomType, hash_key: :room, null: false, description: "The room that was created."

  argument :room, Types::RoomInputType, required: true, description: "The room to create."
  authorize_create_convention_associated_model :rooms

  def resolve(**args)
    room = convention.rooms.create!(args[:room].to_h)

    { room: }
  end
end
