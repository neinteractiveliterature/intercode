# frozen_string_literal: true
class Mutations::CreateOrderEntry < Mutations::BaseMutation
  description "Create a new order entry."
  include OrderEntryInputs

  field :order_entry,
        Types::OrderEntryType,
        hash_key: :order_entry,
        null: false,
        description: "The order entry that was created."

  argument :order_entry,
           Types::OrderEntryInputType,
           required: true,
           camelize: false,
           description: "The order entry to create."
  argument :order_id, ID, required: false, camelize: true, description: "The ID of the order."

  attr_reader :order_entry

  def authorized?(order_id: nil, **_args)
    order = Order.find(order_id)
    @order_entry = order.order_entries.new
    self.class.check_authorization(policy(@order_entry), :create)
  end

  def resolve(**args)
    order_entry.assign_attributes(process_order_entry_input(args[:order_entry], order_entry))
    order_entry.save!

    { order_entry: }
  end
end
