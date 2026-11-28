# frozen_string_literal: true
class Types::PricingStructureType < Types::BaseObject
  description "How a price is determined, which may change over time"
  field :price,
        Types::MoneyType,
        resolve_each: true,
        null: true,
        description: "The price at a given time, defaulting to now" do
    argument :time, Types::DateType, required: false, description: "The time to price at"
  end
  field :pricing_strategy, Types::PricingStrategyType, null: false, description: "The way the price is determined"
  field :value, Types::PricingStructureValueType, null: false, description: "The settings for the pricing strategy"

  each_resolver :price do |pricing_structure, _context, **args|
    pricing_structure.price(**args)
  rescue StandardError
    nil
  end
end
