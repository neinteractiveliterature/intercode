# frozen_string_literal: true
class Types::PrintableBucketType < Types::BaseObject
  description "A registration bucket's capacity"

  field :id, ID, null: false, description: "The ID of the bucket"
  field :minimum_slots, Integer, null: true, description: "The minimum number of attendees for this bucket"
  field :name, String, null: false, description: "The name of the bucket"
  field :slots_limited, Boolean, null: false, description: "Whether the bucket has a limited number of slots"
  field :total_slots, Integer, null: true, description: "The maximum number of attendees for this bucket"
end
