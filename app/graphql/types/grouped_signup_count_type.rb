# frozen_string_literal: true
class Types::GroupedSignupCountType < Types::BaseObject
  description "A count of signups sharing the same state, bucket, counted-ness, and team-member status"

  field :bucket,
        Types::RegistrationPolicyBucketType,
        resolve_batch: :batch_bucket,
        null: true,
        description: "The bucket these signups are in"
  field :bucket_key,
        String,
        resolve_batch: :batch_bucket_key,
        null: true,
        deprecation_reason: "Use bucket instead",
        description: "The key of the bucket these signups are in"
  # The object is a Hash, so execute_next needs hash_key: to be told that.  Without it, "count" would call Hash#count.
  # Lint thinks these options are redundant (they are on the original engine), so don't let it remove them.
  # rubocop:disable-next GraphQL/UnnecessaryFieldAlias
  field :count, Integer, hash_key: :count, null: false, description: "The number of signups in this group"
  # rubocop:disable-next GraphQL/UnnecessaryFieldAlias
  field :counted, Boolean, hash_key: :counted, null: false, description: "Whether these signups count towards totals"
  field :requested_bucket,
        Types::RegistrationPolicyBucketType,
        resolve_batch: :batch_requested_bucket,
        null: true,
        description: "The bucket these signups requested"
  field :requested_bucket_key, # rubocop:disable GraphQL/ExtractType
        String,
        resolve_batch: :batch_requested_bucket_key,
        null: true,
        deprecation_reason: "Use requestedBucket instead",
        description: "The key of the bucket these signups requested"
  # rubocop:disable-next GraphQL/UnnecessaryFieldAlias
  field :state, Types::SignupStateType, hash_key: :state, null: false, description: "The state these signups are in"
  # rubocop:disable-next GraphQL/UnnecessaryFieldAlias
  field :team_member,
        Boolean,
        hash_key: :team_member,
        null: false,
        description: "Whether these signups belong to event team members"

  def self.batch_buckets_by(id_key, rows, context)
    ids = rows.filter_map { |row| row[id_key] }.uniq
    buckets = ids.zip(context.dataload_all(Sources::ModelById, RegistrationPolicyBucket, ids)).to_h
    rows.map { |row| buckets[row[id_key]] }
  end

  def self.batch_bucket(rows, context)
    batch_buckets_by(:bucket_id, rows, context)
  end

  def self.batch_requested_bucket(rows, context)
    batch_buckets_by(:requested_bucket_id, rows, context)
  end

  def self.batch_bucket_key(rows, context)
    batch_bucket(rows, context).map { |bucket| bucket&.key }
  end

  def self.batch_requested_bucket_key(rows, context)
    batch_requested_bucket(rows, context).map { |bucket| bucket&.key }
  end

  def bucket
    return unless object[:bucket_id]
    dataloader.with(Sources::ModelById, RegistrationPolicyBucket).load(object[:bucket_id])
  end

  def requested_bucket
    return unless object[:requested_bucket_id]
    dataloader.with(Sources::ModelById, RegistrationPolicyBucket).load(object[:requested_bucket_id])
  end

  def bucket_key
    bucket&.key
  end

  def requested_bucket_key
    requested_bucket&.key
  end
end
