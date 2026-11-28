# frozen_string_literal: true
# rubocop:disable-next GraphQL/GraphqlName
class Types::TeamMemberType < Types::BaseObject
  description "A person who is part of the team running an event"
  graphql_name "TeamMember"
  authorize_record

  field :display_team_member,
        Boolean,
        resolve_each: true,
        null: false,
        description: "Whether to list this person publicly as part of the team"
  field :email, String, resolve_each: true, null: true, description: "This person's email address, if you are signed in"
  field :event,
        Types::EventType,
        association_model: TeamMember,
        null: false,
        description: "The event this person is on the team of"
  field :id, ID, null: false, description: "The ID of this team member"
  field :receive_con_email,
        Boolean,
        resolve_each: true,
        null: false,
        camelize: false,
        description: "Whether this person gets email from the convention about the event"
  # rubocop:disable-next GraphQL/ExtractType
  field :receive_signup_email,
        Types::ReceiveSignupEmailType,
        resolve_each: true,
        null: false,
        camelize: false,
        description: "Which signup notifications this person gets by email"
  field :show_email,
        Boolean,
        resolve_each: true,
        null: false,
        camelize: false,
        description: "Whether to show this person's email address on the event page"
  field :user_con_profile,
        Types::UserConProfileType,
        association_model: TeamMember,
        null: false,
        camelize: false,
        description: "The profile of this team member"

  each_resolver :receive_signup_email do |record, _context|
    record.receive_signup_email.upcase
  end

  each_resolver :display_team_member do |team_member, _context|
    !!team_member.display
  end

  each_resolver :show_email do |record, _context|
    !!record.show_email
  end

  each_resolver :receive_con_email do |record, _context|
    !!record.receive_con_email
  end

  each_resolver :email do |team_member, context|
    next nil unless context[:current_user]
    team_member.email
  end
end
