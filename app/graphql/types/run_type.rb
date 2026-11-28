# frozen_string_literal: true
class Types::RunType < Types::BaseObject
  description <<~MARKDOWN
    A run of an event within a convention. Events can have multiple runs of the course of a convention (with some
    exceptions, such as conventions that use single_event site mode).
  MARKDOWN

  authorize_record

  field :confirmed_limited_signup_count, Integer, resolve_batch: :batch_confirmed_limited_signup_count, null: false do
    description "The number of confirmed signups in limited-signup buckets for this run"
  end
  field :confirmed_signup_count, Integer, resolve_batch: :batch_confirmed_signup_count, null: false do # rubocop:disable GraphQL/ExtractType
    description "The number of confirmed signups (regardless of bucket) for this run"
  end
  field :current_ability_can_signup_summary_run,
        Boolean,
        resolve_batch: :batch_current_ability_can_signup_summary_run,
        null: false do
    description "Whether or not the current user is allowed to request a signup summary of this run"
  end
  field :ends_at, Types::DateType, null: false do
    description "The time at which this run finishes"
  end
  field :event, Types::EventType, resolve_batch: :batch_event, null: false, description: "The event this is a run of"
  field :grouped_signup_counts,
        [Types::GroupedSignupCountType],
        resolve_batch: :batch_grouped_signup_counts,
        null: false do
    description <<~MARKDOWN
      A GroupedSignupCounts object for this run, from which more detailed information about the number of signups can
      be obtained (sliced in various ways).
    MARKDOWN
  end
  field :id, ID, null: false, description: "The ID of this run"
  field :my_signup_ranked_choices,
        [Types::SignupRankedChoiceType],
        resolve_batch: :batch_my_signup_ranked_choices,
        null: false do
    description "The current user's SignupRankedChoices for this Run"
  end
  field :my_signup_requests, [Types::SignupRequestType], resolve_batch: :batch_my_signup_requests, null: false do # rubocop:disable GraphQL/ExtractType
    description "The current user's SignupRequests for this Run"
  end
  field :my_signups, [Types::SignupType], resolve_batch: :batch_my_signups, null: false do
    description "The current user's Signups for this Run"
  end
  field :not_counted_confirmed_signup_count,
        Integer,
        resolve_batch: :batch_not_counted_confirmed_signup_count,
        null: false do
    description "The number of confirmed, but not counted signups for this run"
  end
  field :not_counted_signup_count, Integer, resolve_batch: :batch_not_counted_signup_count, null: false do # rubocop:disable GraphQL/ExtractType
    description "The number of non-counted signups for this run (regardless of confirmation status)"
  end
  field :room_names,
        [String],
        resolve_batch: :batch_room_names,
        null: false,
        description: "The names of all the rooms this run takes place in"
  field :rooms, [Types::RoomType], association_model: Run, null: false, description: "The rooms this run takes place in"
  field :schedule_note, String, null: true do
    description <<~MARKDOWN
      An optional, admin-only note to put on this run.  This note is not visible to most users.
    MARKDOWN
  end
  field :signup_count_by_state_and_bucket_key_and_counted, # rubocop:disable GraphQL/FieldDescription
        Types::JSON,
        resolve_batch: :batch_signup_count_by_state_and_bucket_key_and_counted,
        null: false,
        deprecation_reason: "Please use grouped_signup_counts instead"
  field :signups_paginated, Types::SignupsPaginationType, resolve_each: true, null: false do
    description "The signups for this run"

    argument :filters, Types::SignupFiltersInputType, required: false do
      description "Only return objects matching these filters"
    end
    argument :page, Integer, required: false, description: "The number of the page to return (the first page is 1)"
    argument :per_page, Integer, required: false, camelize: false, description: "The number of items to return per page"
    argument :sort, [Types::SortInputType], required: false, description: "Sort the resulting objects"
  end
  field :starts_at, Types::DateType, null: false, description: "The time at which this run starts"
  field :title_suffix, String, null: true do
    description <<~MARKDOWN
      If present, Intercode will append this suffix string to this run whenever it appears in the UI.  This can be
      used to disambiguate between multiple runs of the same event.
    MARKDOWN
  end
  field :waitlisted_signup_count, Integer, resolve_batch: :batch_waitlisted_signup_count, null: false do
    description "The number of signups currently on the waitlist for this run"
  end

  # Resolvers for values computed from a run's signup counts
  def self.signup_count_resolver(name, &)
    batch_resolver(name) { |runs, context| context.dataload_all(Sources::SignupCount, runs).map(&) }
  end

  # Resolvers for the current user's own records for a run
  def self.my_records_resolver(name, source)
    batch_resolver name do |runs, context|
      next runs.map { [] } unless context[:current_user]
      context.dataload_all(source, context[:current_user], runs)
    end
  end

  batch_resolver :event do |runs, context|
    events = context.dataload_all(Sources::ActiveRecordAssociation, Run, :event, runs)
    context.dataload_all(Sources::ActiveRecordAssociation, Event, :convention, events)
    events
  end

  source_resolver :room_names, Sources::RunRoomNames

  signup_count_resolver :confirmed_signup_count do |presenter|
    presenter.signup_count(state: "confirmed", counted: true)
  end

  signup_count_resolver :confirmed_limited_signup_count, &:confirmed_limited_count

  signup_count_resolver :waitlisted_signup_count, &:waitlist_count

  signup_count_resolver :not_counted_signup_count do |presenter|
    presenter.signup_count(state: "confirmed", counted: false) +
      presenter.signup_count(state: "waitlisted", counted: false)
  end

  signup_count_resolver :not_counted_confirmed_signup_count do |presenter|
    presenter.signup_count(state: "confirmed", counted: false)
  end

  signup_count_resolver :grouped_signup_counts, &:grouped_signup_counts

  signup_count_resolver :signup_count_by_state_and_bucket_key_and_counted,
                        &:signup_count_by_state_and_bucket_key_and_counted

  my_records_resolver :my_signups, Sources::MySignups

  my_records_resolver :my_signup_requests, Sources::MySignupRequests

  my_records_resolver :my_signup_ranked_choices, Sources::MySignupRankedChoices

  model_permission_resolver :current_ability_can_signup_summary_run, Run, :signup_summary

  each_resolver :signups_paginated do |record, context, **args|
    scope = record.signups.includes(:user_con_profile)

    Tables::SignupsTableResultsPresenter.new(scope, context[:pundit_user], args[:filters].to_h, args[:sort]).paginate(
      page: args[:page],
      per_page: args[:per_page]
    )
  end

  pagination_field(
    :signup_changes_paginated,
    Types::SignupChangesPaginationType,
    Types::SignupChangeFiltersInputType,
    null: false
  )

  each_resolver :signup_changes_paginated do |record, context, **args|
    scope =
      SignupChangePolicy::Scope.new(
        context[:pundit_user],
        record.signup_changes.includes(
          user_con_profile: %i[convention team_members staff_positions],
          run: {
            event: :convention
          }
        )
      ).resolve

    Tables::SignupChangesTableResultsPresenter.new(scope, args[:filters].to_h, args[:sort]).paginate(
      page: args[:page],
      per_page: args[:per_page]
    )
  end
end
