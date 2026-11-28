# frozen_string_literal: true
class Types::ProductVariantType < Types::BaseObject
  description "One of the options a product comes in, such as a shirt size"
  field :id, ID, null: false, description: "The ID of this product variant"

  field :name, String, null: false, description: "The name of this variant"

  field :description, String, null: true, description: "A description of this variant"

  field :description_html, String, resolve_each: true, null: true, description: "The description, rendered as HTML"

  field :image,
        Types::ActiveStorageAttachmentType,
        resolve_batch: :batch_image,
        null: true,
        description: "A picture of this variant"

  field :image_url,
        String,
        resolve_each: true,
        null: true,
        deprecation_reason: "Please use the image field instead.",
        description: "The URL of the picture of this variant"

  field :override_pricing_structure,
        Types::PricingStructureType,
        null: true,
        description: "The pricing for this variant, if it differs from the product's"

  field :position, Integer, null: true, description: "Where this variant appears among the product's variants"

  field :order_quantities_by_status,
        [Types::OrderQuantityByStatusType],
        resolve_batch: :batch_order_quantities_by_status,
        null: false,
        description: "How many of this variant have been ordered, grouped by order status"

  field :product,
        Types::ProductType,
        association_model: ProductVariant,
        null: false,
        description: "The product this is a variant of"

  each_resolver :description_html do |record, context|
    return unless record.description
    context[:cadmus_renderer].render(record.description, :html)
  end

  source_resolver :image, Sources::ActiveStorageAttachment, ProductVariant, :image

  each_resolver :image_url do |record, _context|
    record.image&.url
  end

  source_resolver :order_quantities_by_status, Sources::OrderQuantityByStatus, ProductVariant
end
