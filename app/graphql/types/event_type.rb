# frozen_string_literal: true
class Types::EventType < Types::BaseObject
  description "An event at a convention"

  include FormResponseAttrsFields

  authorize_record

  field :id, ID, null: false, description: "The ID of this event"

  field :runs, [Types::RunType], resolve_batch: :batch_runs, null: false, description: "The runs of this event" do
    argument :exclude_conflicts,
             Boolean,
             required: false,
             description: "Deprecated; has no effect",
             deprecation_reason: "This parameter hasn't actually worked for a long time"
    argument :finish, Types::DateType, required: false, description: "Only return runs that finish before this time"
    argument :start, Types::DateType, required: false, description: "Only return runs that start after this time"
  end

  field :run, Types::RunType, resolve_batch: :batch_run, null: false, description: "A single run of this event by ID" do
    argument :id, ID, required: false, description: "The ID of the run to return"
  end

  field :team_members,
        [Types::TeamMemberType],
        resolve_batch: :batch_team_members,
        null: false,
        description: "The team members (GMs) of this event"

  field :provided_tickets, [Types::TicketType], null: false, description: "Tickets provided by this event" do
    authorize do |value, _args, context|
      fake_ticket = value.provided_tickets.new(user_con_profile: UserConProfile.new(convention: context[:convention]))
      authorized = Pundit.policy(context[:pundit_user], fake_ticket).read?
      value.provided_tickets.delete(fake_ticket)
      authorized
    end
  end

  field :maximum_event_provided_tickets_overrides,
        [Types::MaximumEventProvidedTicketsOverrideType],
        resolve_batch: :batch_maximum_event_provided_tickets_overrides,
        null: false,
        description: "Overrides for the maximum number of tickets this event can provide"

  field :bucket_keys_with_pending_signups_or_requests,
        [String],
        null: false,
        deprecation_reason: "Use bucket_ids_with_pending_signups_or_requests instead" do
    authorize_action :update
    description <<~MARKDOWN
      The distinct requested_bucket_key values from active signups, pending signup requests, and active signup ranked
      choices for this event. Used to determine which bucket key changes require a remapping UI when editing the
      registration policy.
    MARKDOWN
  end

  # rubocop:disable-next GraphQL/ExtractType
  field :bucket_ids_with_pending_signups_or_requests,
        [ID],
        resolve_batch: :batch_bucket_ids_with_pending_signups_or_requests,
        null: false do
    authorize_action :update
    description <<~MARKDOWN
      The distinct requested_bucket_id values from active signups, pending signup requests, and active signup ranked
      choices for this event. Used to determine which buckets require a remapping UI when editing the registration
      policy and a bucket they're already used in is removed.
    MARKDOWN
  end

  field :registration_policy,
        Types::RegistrationPolicyType,
        association_model: Event,
        null: true,
        description: "The registration policy for this event"

  field :slots_limited,
        Boolean,
        resolve_batch: :batch_slots_limited,
        null: true,
        description: "Whether this event has a limited number of slots"

  field :total_slots,
        Integer,
        resolve_batch: :batch_total_slots,
        null: true,
        description: "The total number of slots available for this event"

  field :short_blurb_html,
        String,
        resolve_batch: :batch_short_blurb_html,
        null: true,
        description: "The short blurb for this event rendered as HTML"

  field :description_html,
        String,
        resolve_batch: :batch_description_html,
        null: true,
        description: "The description of this event rendered as HTML"

  field :admin_notes, String, null: true, description: "Admin-only notes about this event" do
    authorize_action :read_admin_notes
  end

  field :my_rating,
        Integer,
        resolve_batch: :batch_my_rating,
        null: true,
        description: "The current user's rating for this event (1 or -1)"

  field :form_response_changes,
        [Types::FormResponseChangeType],
        resolve_batch: :batch_form_response_changes,
        null: false,
        description: "The history of changes to this event's form response" do
    authorize_action :update
  end

  field :images,
        [Types::ActiveStorageAttachmentType],
        resolve_batch: :batch_images,
        null: false,
        description: "Images attached to this event"

  field :age_restrictions,
        String,
        null: true,
        description: "Age restrictions for this event (deprecated)",
        deprecation_reason:
          "Has not worked correctly in a long time.  Please use form_response_attrs or form_response_attrs_json."
  field :author, String, null: true, description: "The author(s) of this event"
  field :can_play_concurrently,
        Boolean,
        null: false,
        description: "Whether attendees can sign up for this event at the same time as other events"
  field :con_mail_destination,
        String,
        null: true,
        description: "Where convention emails about this event should be sent"
  field :content_warnings, String, null: true, description: "Content warnings for this event"
  field :convention,
        Types::ConventionType,
        association_model: Event,
        null: false,
        description: "The convention this event belongs to"
  field :created_at, Types::DateType, null: true, description: "When this event was created"
  field :description, String, null: true, description: "The full description of this event"
  field :email, String, null: true, description: "The contact email for this event"
  field :form, Types::FormType, resolve_batch: :batch_form, null: true, description: "The form used for this event"
  field :length_seconds, Integer, null: false, description: "The length of this event in seconds"
  field :organization, String, null: true, description: "The organization running this event"
  field :participant_communications,
        String,
        null: true,
        description: "Communications to send to participants of this event"
  field :private_signup_list, Boolean, null: true, description: "Whether the signup list for this event is private"
  field :short_blurb, String, null: true, description: "A short description of this event" # rubocop:disable GraphQL/ExtractType
  field :status, String, null: true, description: "The status of this event (active, dropped, etc.)"
  field :ticket_types,
        [Types::TicketTypeType],
        association_model: Event,
        null: false,
        description: "The ticket types associated with this event"
  field :title, String, null: true, description: "The title of this event"
  field :url, String, null: true, description: "The URL for more information about this event"

  field :event_category,
        Types::EventCategoryType,
        association_model: Event,
        null: false,
        description: "The category of this event"

  # Loads what #form needs for several events at once
  def self.preload_forms(events, context)
    categories = context.dataload_all(Sources::ActiveRecordAssociation, Event, :event_category, events)
    context.dataload_all(Sources::ActiveRecordAssociation, EventCategory, :event_form, categories)
  end

  batch_resolver :form do |records, context|
    preload_forms(records, context)
  end

  batch_resolver :runs do |events, context, start: nil, finish: nil, exclude_conflicts: nil|
    context.dataload_all(Sources::EventRuns, start, finish, exclude_conflicts, context[:pundit_user], events)
  end

  batch_resolver :run do |events, context, **args|
    Array.new(events.size, context.dataloader.with(Sources::ModelById, Run).load(args[:id]))
  end

  batch_resolver :team_members do |events, context|
    team_members_by_event = context.dataload_all(Sources::EventTeamMembers, context[:pundit_user], events)
    return team_members_by_event unless context[:query_from_liquid]

    team_members_by_event.map { |team_members| team_members.select(&:display?) }
  end

  batch_resolver :maximum_event_provided_tickets_overrides do |events, context|
    overrides =
      context.dataload_all(Sources::ActiveRecordAssociation, Event, :maximum_event_provided_tickets_overrides, events)
    overrides.map { |event_overrides| event_overrides.select { |override| policy_for(context, override).read? } }
  end

  batch_resolver :slots_limited do |events, context|
    policies = context.dataload_all(Sources::ActiveRecordAssociation, Event, :registration_policy, events)
    context.dataload_all(Sources::ActiveRecordAssociation, RegistrationPolicy, :buckets, policies.compact)
    policies.map(&:slots_limited?)
  end

  batch_resolver :total_slots do |events, context|
    policies = context.dataload_all(Sources::ActiveRecordAssociation, Event, :registration_policy, events)
    context.dataload_all(Sources::ActiveRecordAssociation, RegistrationPolicy, :buckets, policies.compact)
    policies.map(&:total_slots)
  end

  def self.short_blurb_markdown_key(event)
    [[event, "short_blurb_html"], event.short_blurb, event.images_attachments.index_by { |att| att.filename.to_s }]
  end

  batch_resolver :short_blurb_html do |events, context|
    attachments = context.dataload_all(Sources::ActiveRecordAssociation, Event, :images_attachments, events)
    context.dataload_all(
      Sources::ActiveRecordAssociation,
      ActiveStorage::Attachment,
      :blob,
      attachments.flat_map(&:to_a)
    )
    keys = events.map { |event| short_blurb_markdown_key(event) }
    context.dataload_all(Sources::Markdown, "event", "No information provided", context[:controller], keys)
  end

  batch_resolver :description_html do |events, context|
    attachments = context.dataload_all(Sources::ActiveRecordAssociation, Event, :images_attachments, events)
    context.dataload_all(
      Sources::ActiveRecordAssociation,
      ActiveStorage::Attachment,
      :blob,
      attachments.flat_map(&:to_a)
    )
    keys =
      events.map do |event|
        images = event.images_attachments.index_by { |attachment| attachment.filename.to_s }
        [[event, "description_html"], event.description, images]
      end
    context.dataload_all(Sources::Markdown, "event", "No information provided", context[:controller], keys)
  end

  def self.can_read_my_rating?(event, context)
    rating = EventRating.new(user_con_profile: context[:user_con_profile], event:)
    EventRatingPolicy.new(context[:pundit_user], rating).read?
  end

  batch_resolver :my_rating do |events, context|
    profile = context[:user_con_profile]
    return Array.new(events.size) unless profile

    readable = events.select { |event| can_read_my_rating?(event, context) }
    ratings = readable.zip(context.dataload_all(Sources::EventRating, profile, readable)).to_h
    events.map { |event| ratings[event] }
  end

  batch_resolver :form_response_changes do |records, context|
    changes = context.dataload_all(Sources::ActiveRecordAssociation, Event, :form_response_changes, records)
    changes.map { |record_changes| CompactingFormResponseChangesPresenter.new(record_changes).compacted_changes }
  end

  source_resolver :images, Sources::ActiveStorageAttachment, Event, :images

  source_resolver :bucket_ids_with_pending_signups_or_requests, Sources::EventPendingBucketIds
end
