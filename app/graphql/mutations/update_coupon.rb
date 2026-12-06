# frozen_string_literal: true
class Mutations::UpdateCoupon < Mutations::BaseMutation
  description "Update an existing coupon."
  field :coupon, Types::CouponType, hash_key: :coupon, null: false, description: "The coupon that was updated."

  argument :coupon, Types::CouponInputType, required: true, description: "The new attributes for the coupon."
  argument :id, ID, required: false, description: "The ID of the coupon to update."

  load_and_authorize_convention_associated_model :coupons, :id, :update

  def resolve(**args)
    coupon_fields = args[:coupon].to_h

    if coupon_fields[:fixed_amount].present?
      coupon_fields[:fixed_amount] = MoneyHelper.coerce_money_input(coupon_fields[:fixed_amount])
    end

    coupon.update!(coupon_fields)

    { coupon: }
  end
end
