# frozen_string_literal: true
class Mutations::DeleteOrderEntry < Mutations::BaseMutation
  description "Delete a order entry."
  field :order_entry,
        Types::OrderEntryType,
        hash_key: :order_entry,
        null: false,
        description: "The order entry that was deleted."

  argument :id, ID, required: false, description: "The ID of the order entry to delete."

  load_and_authorize_model_with_id OrderEntry, :id, :update

  def resolve(**_args)
    order_entry.destroy!
    { order_entry: }
  end
end
