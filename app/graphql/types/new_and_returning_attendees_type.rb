# frozen_string_literal: true
# The objects of this type are hashes.  execute_next only reads a hash through hash_key:, even where the key matches the
# field name.
# rubocop:disable-next GraphQL/UnnecessaryFieldAlias
class Types::NewAndReturningAttendeesType < Types::BaseObject
  description "A report grouping convention attendees into those new to the organization " \
                "and those who have attended before."

  field :organization_attendance_counts,
        [Types::OrganizationAttendanceCountType],
        hash_key: :organization_attendance_counts,
        null: false,
        description:
          "Attendance counts per attendee across all conventions in the organization, " \
            "used to distinguish new attendees from returning ones."
end
