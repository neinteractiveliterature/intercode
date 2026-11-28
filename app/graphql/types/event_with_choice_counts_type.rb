# frozen_string_literal: true
# The objects of this type are hashes.  execute_next only reads a hash through hash_key:, even where the key matches the
# field name.
# rubocop:disable-next GraphQL/UnnecessaryFieldAlias
class Types::EventWithChoiceCountsType < Types::BaseObject
  description "An event with how many of its signups were each choice"
  field :choice_counts,
        [Types::ChoiceCountType],
        hash_key: :choice_counts,
        null: false,
        description: "The counts of signups by choice and state"
  field :event, Types::EventType, hash_key: :event, null: false, description: "The event"
end
