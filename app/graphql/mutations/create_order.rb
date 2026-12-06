# frozen_string_literal: true
class Mutations::CreateOrder < Mutations::BaseMutation
  description "Create a new order."
  include OrderEntryInputs

  field :order, Types::OrderType, hash_key: :order, null: false, description: "The order that was created."

  argument :order, Types::OrderInputType, required: true, description: "The order to create."
  argument :order_entries,
           [Types::OrderEntryInputType],
           required: false,
           camelize: false,
           description: "The entries in the order."
  argument :status, Types::OrderStatusType, required: true, description: "The status to give the order."
  argument :user_con_profile_id,
           ID,
           required: false,
           camelize: true,
           description: "The ID of the user profile placing the order."

  attr_reader :order

  define_method :authorized? do |args|
    user_con_profile = UserConProfile.find(args[:user_con_profile_id])
    @order = user_con_profile.orders.new
    self.class.check_authorization(policy(@order), :create)
  end

  # rubocop:disable-next Metrics/AbcSize
  def resolve(**args)
    raise GraphQL::ExecutionError, "Cannot create pending orders" if args[:status] == "pending"

    order_attrs = args[:order].to_h.merge(status: args[:status], submitted_at: Time.zone.now)
    if order_attrs[:payment_amount]
      order_attrs[:payment_amount] = MoneyHelper.coerce_money_input(order_attrs[:payment_amount])
    end
    order.assign_attributes(order_attrs)
    order.save!

    (args[:order_entries] || []).each do |order_entry_input|
      order_entry = order.order_entries.new
      order_entry.assign_attributes(process_order_entry_input(order_entry_input, order_entry))
      order_entry.save!

      next unless order_entry_input.ticket_id

      ticket = Ticket.where(user_con_profile_id: @order.user_con_profile.id).find(order_entry_input.ticket_id)
      ticket.update!(order_entry:)
      order_entry.tickets.reload
    end

    { order: }
  end
end
