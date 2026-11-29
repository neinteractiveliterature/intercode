# frozen_string_literal: true
class Types::SignupType < Types::BaseObject
  description "A signup for a run of an event"

  authorize_record

  field :age_restrictions_check,
        String,
        resolve_batch: :batch_age_restrictions_check,
        null: false,
        camelize: false,
        description: "Whether the signed-up attendee meets the event's age restrictions, if any"
  field :bucket,
        Types::RegistrationPolicyBucketType,
        resolve_batch: :batch_bucket,
        null: true,
        description: "The bucket assigned to this signup"
  field :bucket_key,
        String,
        resolve_batch: :batch_bucket_key,
        null: true,
        camelize: false,
        deprecation_reason: "Use bucket instead",
        description: "The key of the bucket assigned to this signup"
  field :counted,
        Boolean,
        resolve_each: true,
        null: false,
        description: "Whether this signup counts towards the event's and attendee's signup totals"
  field :id, ID, null: false, description: "The ID of this signup"
  field :requested_bucket, Types::RegistrationPolicyBucketType, association_model: Signup, null: true do
    description "The bucket this signup requested, if any"
    authorize_action :read_requested_bucket_key
  end
  field :requested_bucket_key, # rubocop:disable GraphQL/ExtractType
        String,
        resolve_batch: :batch_requested_bucket_key,
        null: true,
        camelize: false,
        deprecation_reason: "Use requestedBucket instead" do
    description "The key of the bucket this signup requested, if any"
    authorize_action :read_requested_bucket_key
  end
  field :state, Types::SignupStateType, null: false, description: "The state of this signup"

  field :choice, Int, resolve_batch: :batch_choice, null: true do
    description "The order in which this signup was made, among the attendee's other counted signups"
    authorize { |_value, _args, context| Pundit.policy(context[:pundit_user], context[:convention]).view_reports? }
  end
  field :expires_at,
        Types::DateType,
        null: true,
        description: "When this signup will expire, if it's being held temporarily"
  field :run, Types::RunType, resolve_batch: :batch_run, null: false, description: "The run this signup is for"
  field :user_con_profile,
        Types::UserConProfileType,
        resolve_batch: :batch_user_con_profile,
        null: false,
        camelize: false,
        description: "The profile of the person who is signed up"
  field :waitlist_position,
        Int,
        resolve_batch: :batch_waitlist_position,
        null: true,
        camelize: false,
        description: "This signup's position on the waitlist, if it's waitlisted"

  field :created_at, Types::DateType, null: false, camelize: false, description: "When this signup was created"
  field :updated_at, Types::DateType, null: false, camelize: false, description: "When this signup was last updated"

  # Why not just do this as an authorized hook?  We need it to be safe to ask for this data even if
  # you can't actually read it
  batch_resolver :bucket do |signups, context|
    buckets = context.dataload_all(Sources::ActiveRecordAssociation, Signup, :bucket, signups)
    signups
      .zip(buckets)
      .map do |signup, bucket|
        bucket if bucket&.expose_attendees? || policy_for(context, signup).read_requested_bucket_key?
      end
  end

  batch_resolver :bucket_key do |signups, context|
    batch_bucket(signups, context).map { |bucket| bucket&.key }
  end

  batch_resolver :requested_bucket_key do |signups, context|
    buckets = context.dataload_all(Sources::ActiveRecordAssociation, Signup, :requested_bucket, signups)
    buckets.map { |bucket| bucket&.key }
  end

  # Through the association, so that a run the signup already has isn't loaded again without its event
  batch_resolver :run do |signups, context|
    context.dataload_all(Sources::ActiveRecordAssociation, Signup, :run, signups)
  end

  batch_resolver :user_con_profile do |signups, context|
    # team_members and staff_positions are needed by UserConProfilePolicy to authorize each profile
    source =
      context.dataloader.with(Sources::ModelById, UserConProfile, includes: %i[convention team_members staff_positions])
    source.load_all(signups.map(&:user_con_profile_id))
  end

  source_resolver :choice, Sources::SignupChoice

  batch_resolver :waitlist_position do |signups, context|
    waitlisted = signups.select(&:waitlisted?)
    positions = waitlisted.zip(context.dataload_all(Sources::WaitlistPosition, waitlisted)).to_h
    signups.map { |signup| positions[signup] }
  end

  batch_resolver :age_restrictions_check do |signups, context|
    # preload everything the check reads, so that it doesn't query once per signup
    %i[run event user_con_profile].each do |association|
      context.dataload_all(Sources::ActiveRecordAssociation, Signup, association, signups)
    end
    signups.map(&:age_restrictions_check)
  end

  each_resolver :counted do |signup, _context|
    !!signup.counted
  end
end
