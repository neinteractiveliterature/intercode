# frozen_string_literal: true
class Types::PrintableEventSignupType < Types::BaseObject
  description "A signup, as listed on a printable event report"

  field :counted, Boolean, null: false, description: "Whether the signup counts towards the run's totals"
  field :id, ID, null: false, description: "The ID of the signup"
  field :name_inverted, String, null: false, description: "The attendee's name in Last, First format"
  field :requested_bucket_name, String, null: true, description: "The name of the bucket the attendee asked for"
end
