# frozen_string_literal: true
class Mutations::CreateCouponApplication < Mutations::BaseMutation
  description "Create a new coupon application."
  field :coupon_application,
        Types::CouponApplicationType,
        hash_key: :coupon_application,
        null: false,
        description: "The coupon application that was created."
  argument :coupon_code, String, required: true, camelize: false, description: "The attributes for the new coupon code."
  argument :order_id, ID, required: false, camelize: true, description: "The ID of the order."

  load_and_authorize_model_with_id Order, :id, :manage_coupons, argument_name: :order_id

  def resolve(coupon_code:, **_args)
    convention = order.user_con_profile.convention
    coupon = convention.coupons.where("lower(code) = ?", coupon_code.downcase.strip).first
    raise GraphQL::ExecutionError, "No coupon with code “#{coupon_code}” found in #{convention.name}" unless coupon
    raise GraphQL::ExecutionError, "Coupon #{coupon.code} is expired" if coupon.expired?
    raise GraphQL::ExecutionError, "Coupon #{coupon.code} has been used up already" if coupon.usage_limit_reached?

    coupon_application = order.coupon_applications.create!(coupon:)
    { coupon_application: }
  end
end
