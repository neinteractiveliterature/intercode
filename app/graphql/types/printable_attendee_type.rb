# frozen_string_literal: true
class Types::PrintableAttendeeType < Types::BaseObject
  description "An attendee's printable schedule"

  field :id, ID, null: false, description: "The ID of the attendee's profile"
  field :name_inverted, String, null: false, description: "The attendee's name in Last, First format"
  field :signups,
        [Types::PrintableAttendeeSignupType],
        null: false,
        description: "Signups that aren't withdrawn, in order of start time"
  field :team_member_events,
        [Types::PrintableEventType],
        null: false,
        description: "Reports for the events the attendee runs"
end
