# frozen_string_literal: true

module Types
  class SignupRankedChoiceType < Types::BaseObject
    description <<~MARKDOWN
      In a ranked-choice signup convention, SignupRankedChoices are the items in a user's signup queue.  Users may have
      as many of these as they like.  When SignupRounds open, Intercode will automatically attempt to sign users up for
      the number of events they're allowed at this time based on their SignupRankedChoices.
    MARKDOWN

    authorize_record

    field :created_at, Types::DateType, null: false, description: "The time this choice was added to the user's queue"
    field :id, ID, null: false, description: "The ID of this SignupRankedChoice"
    field :prioritize_waitlist, Boolean, null: false do
      description <<~MARKDOWN
        If true, this ranked choice will prioritize itself even if the event is full (and therefore the attendee would
        end up on the waitlist)
      MARKDOWN
    end
    field :priority, Integer, null: false do
      description "The priority of this choice (lower numbers are higher priority)"
    end
    field :ranked_choice_decisions, [RankedChoiceDecisionType], association_model: SignupRankedChoice, null: false do
      description "All the automated decisions that have been made about this choice"
    end
    field :requested_bucket, Types::RegistrationPolicyBucketType, association_model: SignupRankedChoice, null: true do
      description "The bucket that this choice is trying to sign up in (or null, if it's a no-preference signup)"
    end
    field :requested_bucket_key, # rubocop:disable GraphQL/ExtractType
          String,
          resolve_batch: :batch_requested_bucket_key,
          null: true,
          deprecation_reason: "Use requestedBucket instead" do
      description "The bucket that this choice is trying to sign up in (or null, if it's a no-preference signup)"
    end
    field :result_signup, Types::SignupType, association_model: SignupRankedChoice, null: true do
      description "The resulting Signup from processing this choice, if it has been processed"
    end
    field :result_signup_request, Types::SignupRequestType, association_model: SignupRankedChoice, null: true do # rubocop:disable GraphQL/ExtractType
      description <<~MARKDOWN
        The resulting SignupRequest from processing this choice, if it has been processed (and is in a moderated-signup
        convention)
      MARKDOWN
    end
    field :simulated_skip_reason,
          Types::SimulatedSkipReasonType,
          resolve_batch: :batch_simulated_skip_reason,
          null: true do
      description "If this choice would be skipped if executed now, the reason why.  If it wouldn't, null."
    end
    field :state, Types::SignupRankedChoiceStateType, null: false do
      description "The current processing state of this choice (e.g. pending, accepted)"
    end
    field :target_run, Types::RunType, association_model: SignupRankedChoice, null: false do
      description "The event run that this choice is trying to sign up for"
    end
    field :updated_at, Types::DateType, null: false, description: "The last time this choice was modified"
    field :updated_by, Types::UserType, null: false, description: "The user who last updated this choice" # rubocop:disable GraphQL/ExtractType
    field :user_con_profile, Types::UserConProfileType, association_model: SignupRankedChoice, null: false do
      description "The user whose queue this choice is part of"
    end
    field :waitlist_position_cap, Integer, null: true do
      description <<~MARKDOWN
        If set, this ranked choice will only prioritize waitlisting if the attendee would be at this position or lower
        on the waitlist.  Only relevant when prioritize_waitlist is true.
      MARKDOWN
    end

    batch_resolver :simulated_skip_reason do |choices, context|
      requests =
        choices.map do |choice|
          context.dataloader.with(Sources::SimulatedSkipReason, choice.user_con_profile).request(choice)
        end
      requests.map(&:load)
    end

    batch_resolver :requested_bucket_key do |records, context|
      buckets = context.dataload_all(Sources::ActiveRecordAssociation, SignupRankedChoice, :requested_bucket, records)
      buckets.map { |bucket| bucket&.key }
    end
  end
end
