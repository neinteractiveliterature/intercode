# frozen_string_literal: true
class Types::PrintableAttendeesPaginationType < Types::PaginationType
  description "One page of attendees' printable schedules"

  entries_field Types::PrintableAttendeeType
end
