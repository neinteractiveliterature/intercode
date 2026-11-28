# frozen_string_literal: true
# The objects of this type are hashes.  execute_next only reads a hash through hash_key:, even where the key matches the
# field name.
# rubocop:disable-next GraphQL/UnnecessaryFieldAlias
class Types::SignupCountByStateType < Types::BaseObject
  description "The number of signups in one state"
  field :count, Int, hash_key: :count, null: false, description: "The number of signups"
  field :state, Types::SignupStateType, hash_key: :state, null: false, description: "The state"
end
