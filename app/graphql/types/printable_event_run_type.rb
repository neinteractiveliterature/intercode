# frozen_string_literal: true
class Types::PrintableEventRunType < Types::BaseObject
  description "A run and its signups, as printed on an event report"

  field :available_slot_count, Integer, null: false, description: "The number of open slots across all limited buckets"
  field :confirmed_buckets_description,
        String,
        null: true,
        description: "Confirmed counts by bucket, if there's more than one bucket"
  field :confirmed_count, Integer, null: false, description: "The number of confirmed signups"
  field :confirmed_signups, # rubocop:disable GraphQL/ExtractType
        [Types::PrintableEventSignupType],
        null: false,
        description: "Confirmed signups, sorted by name"
  field :id, ID, null: false, description: "The ID of the run"
  field :room_names, [String], null: false, description: "The names of the run's rooms"
  field :starts_at, Types::DateType, null: false, description: "When the run starts"
  field :title_suffix, String, null: true, description: "The suffix distinguishing this run from the event's other runs"
  field :waitlist_count, Integer, null: false, description: "The number of waitlisted signups"
  field :waitlisted_signups,
        [Types::PrintableEventSignupType],
        null: false,
        description: "Waitlisted signups, in signup order"
end
