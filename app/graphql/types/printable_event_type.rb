# frozen_string_literal: true
class Types::PrintableEventType < Types::BaseObject
  description "An event, as printed on an event report"

  field :buckets, [Types::PrintableBucketType], null: false, description: "The event's registration buckets"
  field :id, ID, null: false, description: "The ID of the event"
  field :runs, [Types::PrintableEventRunType], null: false, description: "The runs, in order of start time"
  field :team_member_heading,
        String,
        null: false,
        description: "The plural, titleized name for the event's team members"
  field :team_member_names, [String], null: false, description: "The names of the team members" # rubocop:disable GraphQL/ExtractType
  field :title, String, null: false, description: "The title of the event"
end
