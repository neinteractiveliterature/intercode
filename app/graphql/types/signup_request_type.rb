# frozen_string_literal: true
class Types::SignupRequestType < Types::BaseObject
  description <<~MARKDOWN
    In a moderated-signup convention, SignupRequests are the queue of signups that users have asked to do.  Convention
    staff can go through these requests and accept them (which produces a Signup) or reject them.
  MARKDOWN

  authorize_record

  field :created_at, Types::DateType, null: false, description: "The time this request was put in"
  field :id, ID, null: false, description: "The ID of this SignupRequest"
  field :replace_signup, Types::SignupType, association_model: SignupRequest, null: true do
    description <<~MARKDOWN
      The signup that this request is asking to replace (e.g. if the user is trying to leave a conflicting event).  If
      this request is accepted, the replace_signup will be withdrawn.
    MARKDOWN
  end
  field :requested_bucket, Types::RegistrationPolicyBucketType, association_model: SignupRequest, null: true do
    description "The bucket that this request is asking to sign up in (or null, if it's a no-preference signup)"
  end
  field :requested_bucket_key, # rubocop:disable GraphQL/ExtractType
        String,
        resolve_batch: :batch_requested_bucket_key,
        null: true,
        deprecation_reason: "Use requestedBucket instead" do
    description "The bucket that this request is asking to sign up in (or null, if it's a no-preference signup)"
  end
  field :result_signup, Types::SignupType, association_model: SignupRequest, null: true do
    description "The resulting Signup from accepting this request, if it has been accepted"
  end
  field :signup_ranked_choice, Types::SignupRankedChoiceType, association_model: SignupRequest, null: true do
    description "The SignupRankedChoice this request resulted from, if any"
  end
  field :state, Types::SignupRequestStateType, null: false do
    description "The current processing state of this request (e.g. pending, accepted, rejected)"
  end
  field :target_run,
        Types::RunType,
        association_model: SignupRequest,
        null: false,
        description: "The run the user would like to sign up for"
  field :updated_at, Types::DateType, null: false, description: "The last time this request was modified"
  field :updated_by, Types::UserType, null: false, description: "The last user who modified this request" # rubocop:disable GraphQL/ExtractType
  field :user_con_profile,
        Types::UserConProfileType,
        association_model: SignupRequest,
        null: false,
        description: "The user who made this request"

  batch_resolver :requested_bucket_key do |records, context|
    buckets = context.dataload_all(Sources::ActiveRecordAssociation, SignupRequest, :requested_bucket, records)
    buckets.map { |bucket| bucket&.key }
  end
end
