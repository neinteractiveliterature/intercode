# frozen_string_literal: true
class Types::PrintableReportsType < Types::BaseObject
  description "The data for a convention's printable reports"

  field :attendee, Types::PrintableAttendeeType, null: false, description: "One attendee's printable schedule" do
    argument :user_con_profile_id, ID, required: true, description: "The ID of the attendee's profile"
  end
  field :attendees_paginated, Types::PrintableAttendeesPaginationType, null: false do
    description "The schedules of everyone with a ticket, sorted by name"
    argument :page, Integer, required: false, description: "The number of the page to return (the first page is 1)"
    argument :per_page, Integer, required: false, camelize: false do
      description "The number of attendees per page.  Defaults to 100, can go up to 200."
    end
  end
  field :events, [Types::PrintableEventType], null: false do
    description "Every event that isn't a volunteer event, with its signups"
  end
  field :events_by_time, [Types::PrintableScheduleRunType], null: false do
    description "Every run except filler events, in order of start time"
  end
  field :rooms, [Types::PrintableRoomScheduleType], null: false, description: "Each room's schedule"
  field :volunteer_events, [Types::PrintableVolunteerEventType], null: false do
    description "Volunteer events, with who signed up for each shift"
  end
end
