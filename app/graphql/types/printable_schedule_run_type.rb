# frozen_string_literal: true
class Types::PrintableScheduleRunType < Types::BaseObject
  description "A run, as listed on a printable schedule"

  field :ends_at, Types::DateType, null: false, description: "When the run ends"
  field :event_title, String, null: false, description: "The title of the event"
  field :id, ID, null: false, description: "The ID of the run"
  field :rooms, [Types::RoomType], null: false, description: "The rooms the run takes place in"
  field :starts_at, Types::DateType, null: false, description: "When the run starts"
  field :title_suffix, String, null: true, description: "The suffix distinguishing this run from the event's other runs"
end
