# frozen_string_literal: true
# The objects of this type are hashes.  execute_next only reads a hash through hash_key:, even where the key matches the
# field name.
# rubocop:disable-next GraphQL/UnnecessaryFieldAlias
class Types::SalesCountByProductAndPaymentAmountType < Types::BaseObject
  description "How many of a product were sold at a particular price"
  field :count, Integer, hash_key: :count, null: false, description: "The number sold"
  field :payment_amount,
        Types::MoneyType,
        hash_key: :payment_amount,
        null: false,
        description: "The price paid for each"
  field :product,
        Types::ProductType,
        resolve_batch: :batch_product,
        null: false,
        description: "The product that was sold"
  field :status, Types::OrderStatusType, hash_key: :status, null: false, description: "The status of the orders counted"

  batch_resolver :product do |rows, context|
    context.dataload_all(Sources::ModelById, Product, rows.pluck(:product_id))
  end
end
