# frozen_string_literal: true
class Types::PrintableRoomScheduleType < Types::BaseObject
  description "A room and everything scheduled in it"

  field :id, ID, null: false, description: "The ID of the room"
  field :name, String, null: true, description: "The name of the room"
  field :runs,
        [Types::PrintableScheduleRunType],
        null: false,
        description: "The runs in this room, in order of start time"
end
