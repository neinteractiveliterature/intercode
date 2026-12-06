# frozen_string_literal: true
class Mutations::RateEvent < Mutations::BaseMutation
  description "Rate event."
  field :event, Types::EventType, hash_key: :event, null: false, description: "The event that this mutation affected."

  argument :event_id, ID, required: false, camelize: true, description: "The ID of the event."
  argument :rating, Integer, required: true, description: "The rating to give."

  define_authorization_check { |_args| !!user_con_profile && !assumed_identity_from_profile }

  def resolve(rating:, event_id: nil)
    event_rating = user_con_profile.event_ratings.find_or_initialize_by(event_id:)
    event_rating.rating = rating
    event_rating.save!

    { event: event_rating.event }
  end
end
