# frozen_string_literal: true
class Types::OrganizationAttendanceCountType < Types::BaseObject
  description "Attendance data for a single attendee across all conventions in the organization."

  field :attended_conventions,
        [Types::ConventionType],
        resolve_batch: :batch_attended_conventions,
        null: false,
        description: "All conventions in the organization that this attendee has attended."
  field :current_convention_user_con_profile,
        Types::UserConProfileType,
        null: false,
        description: "The attendee's profile for the current convention."
  field :user_con_profiles,
        [Types::UserConProfileType],
        resolve_batch: :batch_user_con_profiles,
        null: false,
        description: "IDs of all the attendee's profiles across conventions in the organization."
  field :user_id, ID, null: false, description: "The ID of the user account for this attendee." # rubocop:disable GraphQL/ExtractType

  batch_resolver :attended_conventions do |counts, context|
    ids = counts.map(&:attended_convention_ids)
    unique_ids = ids.flatten.uniq
    records = unique_ids.zip(context.dataload_all(Sources::ModelById, Convention, unique_ids)).to_h
    ids.map { |record_ids| record_ids.map { |id| records[id] } }
  end

  batch_resolver :user_con_profiles do |counts, context|
    ids = counts.map(&:user_con_profile_ids)
    unique_ids = ids.flatten.uniq
    records = unique_ids.zip(context.dataload_all(Sources::ModelById, UserConProfile, unique_ids)).to_h
    ids.map { |record_ids| record_ids.map { |id| records[id] } }
  end
end
