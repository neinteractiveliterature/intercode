# frozen_string_literal: true
class Types::PrintableVolunteerRunType < Types::BaseObject
  description "A volunteer shift and who signed up for it"

  field :has_signups, Boolean, null: false, description: "Whether anyone has ever signed up for this shift"
  field :id, ID, null: false, description: "The ID of the run"
  field :signup_names, [String], null: false, description: "The names of those occupying a slot, sorted"
  field :starts_at, Types::DateType, null: false, description: "When the shift starts"
end
