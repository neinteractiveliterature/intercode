# frozen_string_literal: true
class Mutations::UpdateProduct < Mutations::BaseMutation
  description "Update an existing product."
  include ProductMutationHelper

  field :product, Types::ProductType, hash_key: :product, null: false, description: "The product that was updated."

  argument :id, ID, required: false, description: "The ID of the product to update."
  argument :product, Types::ProductInputType, required: true, description: "The new attributes for the product."

  load_and_authorize_convention_associated_model :products, :id, :update

  attr_reader :product

  define_authorization_check do |args|
    @product = convention.products.includes(:product_variants).find(args[:id])
    policy(product).update?
  end

  def resolve(**args)
    product_fields = args[:product].to_h.deep_symbolize_keys
    product_fields[:pricing_structure] = coerce_pricing_structure_input(product_fields[:pricing_structure])

    create_or_update_variants(product, product_fields.delete(:product_variants))

    (product_fields.delete(:delete_variant_ids) || []).each do |variant_id|
      product.product_variants.find { |v| v.id.to_s == variant_id.to_s }.destroy!
    end
    product.product_variants.reload

    product.update!(product_fields)

    { product: }
  end
end
