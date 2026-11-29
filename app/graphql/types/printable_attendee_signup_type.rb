# frozen_string_literal: true
class Types::PrintableAttendeeSignupType < Types::BaseObject
  description "One of an attendee's signups, as printed on their schedule"

  field :id, ID, null: false, description: "The ID of the signup"
  field :run, Types::PrintableScheduleRunType, null: false, description: "The run signed up for"
  field :state, Types::SignupStateType, null: false, description: "The state of the signup"
end
