# frozen_string_literal: true
class Mutations::UpdateUserActivityAlert < Mutations::BaseMutation
  description "Update an existing user activity alert."
  field :user_activity_alert,
        Types::UserActivityAlertType,
        hash_key: :user_activity_alert,
        null: false,
        camelize: false,
        description: "The user activity alert that was updated."

  argument :add_notification_destinations,
           [Types::NotificationDestinationInputType],
           required: true,
           camelize: false,
           description: "Notification destinations to add."
  argument :id, ID, required: false, description: "The ID of the user activity alert to update."
  argument :remove_notification_destination_ids,
           [ID],
           required: false,
           description: "The IDs of notification destinations to remove."
  argument :user_activity_alert,
           Types::UserActivityAlertInputType,
           required: true,
           camelize: false,
           description: "The new attributes for the user activity alert."

  load_and_authorize_convention_associated_model :user_activity_alerts, :id, :update

  def resolve(**args)
    user_activity_alert.update!(args[:user_activity_alert].to_h)

    args[:add_notification_destinations].each do |add_notification_destination|
      user_activity_alert.notification_destinations.create!(add_notification_destination.to_h)
    end

    args[:remove_notification_destination_ids].each do |remove_id|
      user_activity_alert.notification_destinations.find(remove_id).destroy!
    end

    { user_activity_alert: user_activity_alert.reload }
  end
end
