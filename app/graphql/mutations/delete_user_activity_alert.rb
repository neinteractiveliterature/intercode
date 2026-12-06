# frozen_string_literal: true
class Mutations::DeleteUserActivityAlert < Mutations::BaseMutation
  description "Delete a user activity alert."
  field :user_activity_alert,
        Types::UserActivityAlertType,
        hash_key: :user_activity_alert,
        null: false,
        camelize: false,
        description: "The user activity alert that was deleted."

  argument :id, ID, required: false, description: "The ID of the user activity alert to delete."

  load_and_authorize_convention_associated_model :user_activity_alerts, :id, :destroy

  def resolve(**_args)
    user_activity_alert.destroy!

    { user_activity_alert: }
  end
end
