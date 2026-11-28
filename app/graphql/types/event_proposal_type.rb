# frozen_string_literal: true
class Types::EventProposalType < Types::BaseObject
  description "A proposal for a new event, submitted by a convention attendee for review"

  include FormResponseAttrsFields

  authorize_record

  field :id, ID, null: false, description: "The ID of this event proposal"

  field :form,
        Types::FormType,
        resolve_batch: :batch_form,
        null: true,
        description: "The form used for this event proposal"

  field :admin_notes, String, null: true, description: "Admin-only notes about this event proposal" do
    authorize_action :read_admin_notes
  end
  field :convention,
        Types::ConventionType,
        association_model: EventProposal,
        null: false,
        description: "The convention this event proposal belongs to"
  field :created_at, Types::DateType, null: false, description: "When this event proposal was created"
  field :length_seconds, Integer, null: true, description: "The proposed length of the event in seconds"
  field :registration_policy,
        Types::RegistrationPolicyType,
        association_model: EventProposal,
        null: true,
        description: "The proposed registration policy for this event"
  field :status, String, null: false, description: "The status of this event proposal (draft, submitted, etc.)"
  field :submitted_at, Types::DateType, null: true, description: "When this event proposal was submitted for review"
  field :title, String, null: true, description: "The proposed title of the event"
  field :updated_at, Types::DateType, null: false, description: "When this event proposal was last updated"

  field :event,
        Types::EventType,
        association_model: EventProposal,
        null: true,
        description: "The event created from this proposal, if it was accepted"
  field :event_category,
        Types::EventCategoryType,
        association_model: EventProposal,
        null: false,
        description: "The category of this event proposal"
  field :form_response_changes,
        [Types::FormResponseChangeType],
        resolve_batch: :batch_form_response_changes,
        null: false,
        description: "The history of changes to this event proposal's form response"
  field :images,
        [Types::ActiveStorageAttachmentType],
        resolve_batch: :batch_images,
        null: false,
        description: "Images attached to this event proposal"
  field :owner,
        Types::UserConProfileType,
        association_model: EventProposal,
        null: false,
        description: "The convention attendee who submitted this proposal"

  # Loads what #form needs for several proposals at once
  def self.preload_forms(proposals, context)
    categories = context.dataload_all(Sources::ActiveRecordAssociation, EventProposal, :event_category, proposals)
    context.dataload_all(Sources::ActiveRecordAssociation, EventCategory, :event_proposal_form, categories)
  end

  batch_resolver :form do |records, context|
    preload_forms(records, context)
  end

  batch_resolver :form_response_changes do |records, context|
    changes = context.dataload_all(Sources::ActiveRecordAssociation, EventProposal, :form_response_changes, records)
    changes.map { |record_changes| CompactingFormResponseChangesPresenter.new(record_changes).compacted_changes }
  end

  source_resolver :images, Sources::ActiveStorageAttachment, EventProposal, :images
end
