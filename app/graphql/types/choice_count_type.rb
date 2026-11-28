# frozen_string_literal: true
# The objects of this type are hashes.  execute_next only reads a hash through hash_key:, even where the key matches the
# field name.
# rubocop:disable-next GraphQL/UnnecessaryFieldAlias
class Types::ChoiceCountType < Types::BaseObject
  description "How many signups of a state were a person's nth choice"
  field :choice, Integer, hash_key: :choice, null: false, description: "Which choice this was, counting from 1"
  field :count, Integer, hash_key: :count, null: false, description: "The number of signups"
  field :state, Types::SignupStateType, hash_key: :state, null: false, description: "The state of the signups"
end
