# frozen_string_literal: true
class Mutations::CancelOrder < Mutations::BaseMutation
  description "Cancel order."
  field :order, Types::OrderType, hash_key: :order, null: false, description: "The order that this mutation affected."

  argument :id, ID, required: false, description: "The ID of the cancel order to use."
  argument :skip_refund,
           Boolean,
           required: false,
           camelize: false,
           description: "If true, don't refund any payment for this."

  load_and_authorize_model_with_id Order, :id, :cancel

  def resolve(skip_refund: false, **_args)
    CancelOrderService.new(order:, whodunit: current_user, skip_refund:).call!

    { order: }
  end
end
