# frozen_string_literal: true
class Mutations::SetConventionCanceled < Mutations::BaseMutation
  description "Set convention canceled."
  include ScheduledValueInputs

  field :convention,
        Types::ConventionType,
        hash_key: :convention,
        null: false,
        description: "The convention that was set."

  argument :canceled, Boolean, required: true, description: "Whether the convention is canceled."
  argument :id, ID, required: false, description: "The ID of the convention canceled to set."

  define_authorization_check do |args|
    @convention = args[:id] ? Convention.find(args[:id]) : context[:convention]
    policy(@convention).manage?
  end

  def resolve(**args)
    @convention.update!(canceled: args[:canceled])

    { convention: @convention }
  end
end
