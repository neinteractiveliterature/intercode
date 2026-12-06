# frozen_string_literal: true
class Mutations::DeleteCouponApplication < Mutations::BaseMutation
  description "Delete a coupon application."
  field :coupon_application,
        Types::CouponApplicationType,
        hash_key: :coupon_application,
        null: false,
        description: "The coupon application that was deleted."

  argument :id, ID, required: false, description: "The ID of the coupon application to delete."

  load_and_authorize_model_with_id CouponApplication, :id, :manage

  def resolve(**_args)
    coupon_application.destroy!
    { coupon_application: }
  end
end
