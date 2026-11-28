# frozen_string_literal: true
class Types::NotificationDestinationType < Types::BaseObject
  description <<~MARKDOWN
    A destination that notifications will be sent to. This can be a user, a staff position, or a dynamic destination.
    Only one of these can be present.
  MARKDOWN

  field :conditions, [Types::NotificationConditionType], resolve_each: true, null: true do
    description "Conditions that must be met for this destination to be used"
  end
  field :dynamic_destination, Types::NotificationDynamicDestination, null: true, camelize: false do
    description "A dynamic destination that will be used to determine the actual destination"
  end
  field :id, ID, null: false, description: "The ID of the notification destination"
  field :source,
        Types::NotificationSourceType,
        association_model: NotificationDestination,
        null: false,
        description: "The object that will send the notification"
  field :staff_position,
        Types::StaffPositionType,
        association_model: NotificationDestination,
        null: true,
        camelize: false do
    description "The staff position that will receive the notification"
  end
  field :user_con_profile,
        Types::UserConProfileType,
        association_model: NotificationDestination,
        null: true,
        camelize: false do
    description "The user profile that will receive the notification"
  end

  each_resolver :conditions do |record, _context|
    return unless record.conditions
    record.conditions.map { |condition_type, value| { condition_type:, value: } }
  end
end
