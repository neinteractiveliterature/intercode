# frozen_string_literal: true
# The objects of this type are hashes.  execute_next only reads a hash through hash_key:, even where the key matches the
# field name.
# rubocop:disable-next GraphQL/UnnecessaryFieldAlias
class Types::NotificationConditionType < Types::BaseObject
  description "A condition that must be met for a notification to be sent to a destination."

  field :condition_type,
        Types::NotificationConditionTypeType,
        hash_key: :condition_type,
        null: false,
        camelize: false do
    description "The type of condition."
  end
  field :value, Types::JSON, hash_key: :value, null: true do
    description "The value of the condition.  This will vary depending on the condition type."
  end
end
