# frozen_string_literal: true
class Mutations::CreateUserActivityAlert < Mutations::BaseMutation
  description "Create a new user activity alert."
  field :user_activity_alert,
        Types::UserActivityAlertType,
        hash_key: :user_activity_alert,
        null: false,
        camelize: false,
        description: "The user activity alert that was created."

  argument :notification_destinations,
           [Types::NotificationDestinationInputType],
           required: true,
           camelize: false,
           description: "The notification destinations to set."
  argument :user_activity_alert,
           Types::UserActivityAlertInputType,
           required: true,
           camelize: false,
           description: "The user activity alert to create."

  authorize_create_convention_associated_model :user_activity_alerts

  def resolve(user_activity_alert:, notification_destinations:)
    alert = context[:convention].user_activity_alerts.create!(user_activity_alert.to_h)

    notification_destinations.each do |notification_destination|
      alert.notification_destinations.create!(notification_destination.to_h)
    end

    { user_activity_alert: alert.reload }
  end
end
