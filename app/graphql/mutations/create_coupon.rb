# frozen_string_literal: true
class Mutations::CreateCoupon < Mutations::BaseMutation
  description "Create a new coupon."
  field :coupon, Types::CouponType, hash_key: :coupon, null: false, description: "The coupon that was created."

  argument :coupon, Types::CouponInputType, required: true, description: "The coupon to create."
  authorize_create_convention_associated_model :coupons

  def resolve(**args)
    coupon_fields = args[:coupon].to_h

    if coupon_fields[:fixed_amount].present?
      coupon_fields[:fixed_amount] = MoneyHelper.coerce_money_input(coupon_fields[:fixed_amount])
    end

    coupon = convention.coupons.create!(coupon_fields)

    { coupon: }
  end
end
