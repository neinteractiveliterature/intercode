# frozen_string_literal: true
class Types::PrintableVolunteerEventType < Types::BaseObject
  description "A volunteer event and its shifts"

  field :id, ID, null: false, description: "The ID of the event"
  field :runs, [Types::PrintableVolunteerRunType], null: false, description: "The shifts, in order of start time"
  field :title, String, null: false, description: "The title of the event"
end
