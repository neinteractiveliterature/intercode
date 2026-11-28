# frozen_string_literal: true
class Types::SimulatedSkipReasonType < Types::BaseObject
  description "If a SignupRankedChoice would be skipped if executed now, the reason why it would be skipped."

  field :extra, GraphQL::Types::JSON, null: false do
    description "Any additional data the attached to this skip."
  end
  field :reason, Types::RankedChoiceDecisionReasonType, resolve_each: true, null: false do
    description "The reason this choice would be skipped, if any."
  end

  each_resolver :reason do |record, _context|
    record.reason.to_s
  end
end
