# frozen_string_literal: true
class Types::MoneyType < Types::BaseObject
  description "An amount of money in a particular currency"
  field :currency_code, String, resolve_each: true, null: false, description: "The ISO code of the currency"
  field :fractional, Integer, null: false, description: "The amount in the currency's smallest unit, such as cents"

  each_resolver :currency_code do |money, _context|
    money.currency.iso_code
  end
end
