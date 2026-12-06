# frozen_string_literal: true
class Mutations::DeleteCoupon < Mutations::BaseMutation
  description "Delete a coupon."
  field :coupon, Types::CouponType, hash_key: :coupon, null: false, description: "The coupon that was deleted."

  argument :id, ID, required: false, description: "The ID of the coupon to delete."

  load_and_authorize_convention_associated_model :coupons, :id, :destroy

  def resolve(**_args)
    coupon.destroy!
    { coupon: }
  end
end
