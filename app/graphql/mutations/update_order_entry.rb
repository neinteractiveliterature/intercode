# frozen_string_literal: true
class Mutations::UpdateOrderEntry < Mutations::BaseMutation
  description "Update an existing order entry."
  include OrderEntryInputs

  field :order_entry,
        Types::OrderEntryType,
        hash_key: :order_entry,
        null: false,
        description: "The order entry that was updated."

  argument :id, ID, required: false, description: "The ID of the order entry to update."
  argument :order_entry,
           Types::OrderEntryInputType,
           required: true,
           camelize: false,
           description: "The new attributes for the order entry."

  load_and_authorize_model_with_id OrderEntry, :id, :update

  def resolve(**args)
    order_entry.update!(process_order_entry_input(args[:order_entry], order_entry))

    { order_entry: }
  end
end
