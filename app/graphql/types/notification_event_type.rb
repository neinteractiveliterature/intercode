# frozen_string_literal: true
# The objects of this type are hashes.  execute_next only reads a hash through hash_key:, even where the key matches the
# field name.
# rubocop:disable-next GraphQL/UnnecessaryFieldAlias
class Types::NotificationEventType < Types::BaseObject
  description <<~MARKDOWN
    A notification event. This is the event that will trigger a notification to be sent out.
  MARKDOWN

  field :allowed_condition_types,
        [Types::NotificationConditionTypeType],
        hash_key: :allowed_condition_types,
        null: false do
    description "The condition types that are allowed for this notification event."
  end
  field :allowed_dynamic_destinations,
        [Types::NotificationDynamicDestination],
        hash_key: :allowed_dynamic_destinations,
        null: false do # rubocop:disable GraphQL/ExtractType
    description "The dynamic destinations that are allowed for this notification event."
  end
  field :category, String, hash_key: :category, null: false, description: "The category of the notification event."
  field :key, Types::NotificationEventKey, hash_key: :key, null: false do
    description "The key of the notification event."
  end
  field :sends_sms, Boolean, resolve_each: true, null: false do
    description "Whether this notification event sends SMS notifications."
  end

  each_resolver :sends_sms do |record, _context|
    !!record["sends_sms"]
  end
end
