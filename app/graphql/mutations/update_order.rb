# frozen_string_literal: true
class Mutations::UpdateOrder < Mutations::BaseMutation
  description "Update an existing order."
  field :order, Types::OrderType, hash_key: :order, null: false, description: "The order that was updated."

  argument :id, ID, required: false, description: "The ID of the order to update."
  argument :order, Types::OrderInputType, required: true, description: "The new attributes for the order."

  load_and_authorize_model_with_id Order, :id, :update

  def resolve(**args)
    order_attrs = args[:order].to_h
    if order_attrs[:payment_amount]
      order_attrs[:payment_amount] = MoneyHelper.coerce_money_input(order_attrs[:payment_amount])
    end
    order.update!(order_attrs)

    { order: }
  end
end
