# frozen_string_literal: true
class Mutations::DeleteProduct < Mutations::BaseMutation
  description "Delete a product."
  field :product, Types::ProductType, hash_key: :product, null: false, description: "The product that was deleted."

  argument :id, ID, required: false, description: "The ID of the product to delete."

  load_and_authorize_convention_associated_model :products, :id, :destroy

  def resolve(**_args)
    raise StandardError, "This product cannot be deleted because it has been ordered." if product.order_entries.any?

    product.destroy!

    { product: }
  end
end
