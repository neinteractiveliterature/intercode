# frozen_string_literal: true
class Types::SignupChangeType < Types::BaseObject
  description "A record of a single change made to a signup, kept for audit purposes"

  authorize_record

  field :action, Types::SignupChangeActionType, null: false, description: "What triggered this change"
  field :bucket,
        Types::RegistrationPolicyBucketType,
        resolve_batch: :batch_bucket,
        null: true,
        description: "The bucket assigned by this change"
  field :bucket_key,
        String,
        resolve_batch: :batch_bucket_key,
        null: true,
        camelize: false,
        deprecation_reason: "Use bucket or bucketName instead",
        description: "The key of the bucket assigned by this change"
  field :bucket_name, # rubocop:disable GraphQL/ExtractType
        String,
        resolve_batch: :batch_bucket_name,
        null: true,
        camelize: false,
        description: "The name of the bucket assigned by this change, as of when the change happened"
  field :counted,
        Boolean,
        resolve_each: true,
        null: false,
        description: "Whether the signup counted towards totals after this change"
  field :created_at, Types::DateType, null: false, camelize: false, description: "When this change happened"
  field :id, ID, null: false, description: "The ID of this change"
  field :previous_signup_change,
        Types::SignupChangeType,
        association_model: SignupChange,
        null: true,
        description: "The change that happened before this one, if any"
  field :run,
        Types::RunType,
        association_model: SignupChange,
        null: false,
        description: "The run this signup change happened on"
  field :signup,
        Types::SignupType,
        resolve_batch: :batch_signup,
        null: false,
        description: "The signup this change happened to"
  field :state, Types::SignupStateType, null: false, description: "The state of the signup after this change"
  field :updated_at, Types::DateType, null: false, camelize: false, description: "When this change was last updated"
  field :user_con_profile,
        Types::UserConProfileType,
        association_model: SignupChange,
        null: false,
        camelize: false,
        description: "The profile of the person whose signup changed"

  # Ugly AF, but it gets us everything the policy wants
  batch_resolver :signup do |changes, context|
    signups = context.dataload_all(Sources::ActiveRecordAssociation, SignupChange, :signup, changes)
    runs = context.dataload_all(Sources::ActiveRecordAssociation, Signup, :run, signups)
    events = context.dataload_all(Sources::ActiveRecordAssociation, Run, :event, runs)
    context.dataload_all(Sources::ActiveRecordAssociation, Event, :convention, events)
    context.dataload_all(Sources::ActiveRecordAssociation, Signup, :user_con_profile, signups)

    signups
  end

  each_resolver :counted do |record, _context|
    !!record.counted
  end

  # Why not just do this as an authorized hook?  We need it to be safe to ask for this data even if
  # you can't actually read it
  batch_resolver :bucket do |changes, context|
    exposed_buckets(changes, context).map { |exposed, bucket| bucket if exposed }
  end

  batch_resolver :bucket_key do |changes, context|
    batch_bucket(changes, context).map { |bucket| bucket&.key }
  end

  batch_resolver :bucket_name do |changes, context|
    exposed_buckets(changes, context).zip(changes).map { |(exposed, _bucket), change| change.bucket_name if exposed }
  end

  # For each change, whether its bucket may be shown, along with the bucket.
  #
  # The bucket referenced here may have been destroyed since this change was recorded (bucket_id
  # nullifies on delete, bucket_name is kept as a permanent snapshot), so this checks the live
  # bucket's expose_attendees when it still exists, falling back to the read_requested_bucket_key
  # policy otherwise -- same as before this was backed by a real association.
  def self.exposed_buckets(changes, context)
    buckets = context.dataload_all(Sources::ActiveRecordAssociation, SignupChange, :bucket, changes)
    pairs = changes.zip(buckets)
    # only the changes whose bucket doesn't settle it need their signup loaded
    unsettled = pairs.reject { |_change, bucket| bucket&.expose_attendees? }.map(&:first)
    signups = unsettled.zip(batch_signup(unsettled, context)).to_h

    pairs.map do |change, bucket|
      signup = signups[change]
      [signup ? policy_for(context, signup).read_requested_bucket_key? : true, bucket]
    end
  end
  private_class_method :exposed_buckets
end
