# frozen_string_literal: true
# The objects of this type are hashes.  execute_next only reads a hash through hash_key:, even where the key matches the
# field name.
# rubocop:disable-next GraphQL/UnnecessaryFieldAlias
class Types::OrderQuantityByStatusType < Types::BaseObject
  description "How many of something have been ordered in orders of one status"
  field :quantity, Integer, hash_key: :quantity, null: false, description: "The number ordered"
  field :status, String, hash_key: :status, null: false, description: "The status of the orders"
end
