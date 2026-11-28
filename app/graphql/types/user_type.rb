# frozen_string_literal: true
class Types::UserType < Types::BaseObject
  description <<~MARKDOWN
    A user on this instance of Intercode.  Users exist across all conventions.  For each convention a user has logged
    into, they will have an attached UserConProfile.
  MARKDOWN

  authorize_record

  field :email, String, null: true, description: "The user's email address"
  field :event_proposals,
        [Types::EventProposalType],
        resolve_batch: :batch_event_proposals,
        null: false,
        description: "The event proposals owned by this user"
  field :first_name, String, null: true, description: "The user's first name"
  field :id, ID, null: false, description: "The unique ID of this user"
  field :last_name, String, null: true, description: "The user's last name"
  field :name, String, null: true, description: "The user's full name"
  field :name_inverted, String, null: true, description: "The user's full name in Last, First format"
  field :privileges, [String], null: true, description: "The global privileges this user has across all conventions"
  field :user_con_profiles, [Types::UserConProfileType], association_model: User, null: false do
    description "All of the UserConProfiles owned by this user"
  end

  batch_resolver :event_proposals do |users, context|
    proposals_by_user = context.dataload_all(Sources::ActiveRecordAssociation, User, :event_proposals, users)

    # avoid n+1 in the policy check
    ::ActiveRecord::Associations::Preloader.new(records: proposals_by_user.flat_map(&:to_a), associations: :owner).call

    proposals_by_user.map { |proposals| proposals.select { |proposal| policy_for(context, proposal).read? } }
  end
end
