# frozen_string_literal: true
class Types::ProductType < Types::BaseObject
  description "A product available for purchase at a convention"

  field :available, Boolean, null: false, description: "Whether this product is currently available for purchase"
  # rubocop:disable GraphQL/ExtractType
  field :clickwrap_agreement, String, null: true, description: "The raw Liquid template for the clickwrap agreement"
  field :clickwrap_agreement_html,
        String,
        resolve_each: true,
        null: true,
        description: "The rendered HTML of the clickwrap agreement"
  # rubocop:enable GraphQL/ExtractType
  field :convention,
        Types::ConventionType,
        association_model: Product,
        null: false,
        description: "The convention this product belongs to"
  field :description, String, null: true, description: "A description of the product in Liquid template format"
  field :description_html,
        String,
        resolve_each: true,
        null: true,
        description: "The rendered HTML description of the product"
  field :id, ID, null: false, description: "The unique identifier for this product"
  field :image,
        Types::ActiveStorageAttachmentType,
        resolve_batch: :batch_image,
        null: true,
        description: "The product image attachment"
  field :image_url,
        String,
        resolve_each: true,
        null: true,
        deprecation_reason: "Please use the image field instead.",
        description: "The URL of the product image"
  field :name, String, null: false, description: "The name of the product"
  field :order_quantities_by_status,
        [Types::OrderQuantityByStatusType],
        resolve_batch: :batch_order_quantities_by_status,
        null: false,
        description: "The quantities of this product ordered, grouped by order status"
  field :payment_options, [String], null: false, description: "The accepted payment options for this product"
  field :pricing_structure,
        Types::PricingStructureType,
        null: false,
        description: "The pricing structure for this product"
  field :product_variants,
        [Types::ProductVariantType],
        association_model: Product,
        null: false,
        description: "The variants available for this product"
  field :provides_ticket_type,
        Types::TicketTypeType,
        association_model: Product,
        null: true,
        description: "The ticket type this product provides, if any"

  each_resolver :description_html do |product, context|
    next nil unless product.description_template
    context[:cadmus_renderer].render(product.description_template, :html)
  end

  each_resolver :clickwrap_agreement_html do |record, context|
    return nil if record.clickwrap_agreement.blank?
    context[:cadmus_renderer].render(Liquid::Template.parse(record.clickwrap_agreement), :html)
  end

  source_resolver :image, Sources::ActiveStorageAttachment, Product, :image

  each_resolver :image_url do |record, _context|
    record.image&.url
  end

  source_resolver :order_quantities_by_status, Sources::OrderQuantityByStatus, Product
end
