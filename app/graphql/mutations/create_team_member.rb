# frozen_string_literal: true
class Mutations::CreateTeamMember < Mutations::BaseMutation
  description "Create a new team member."
  field :converted_signups,
        [Types::SignupType],
        hash_key: :converted_signups,
        null: false,
        description: "Signups that were converted when the ticket was provided."
  field :move_results,
        [Types::SignupMoveResultType],
        hash_key: :move_results,
        null: false,
        description: "The outcomes of any signups that were moved."
  field :team_member,
        Types::TeamMemberType,
        hash_key: :team_member,
        null: false,
        description: "The team member that was created."
  field :ticket,
        Types::TicketType,
        hash_key: :ticket,
        null: true,
        description: "The ticket provided to the team member, if any."

  argument :event_id, ID, required: false, camelize: true, description: "The ID of the event."
  argument :provide_ticket_type_id,
           ID,
           required: false,
           camelize: true,
           description: "The ID of a ticket type to provide to the team member, if any."
  argument :team_member,
           Types::TeamMemberInputType,
           required: true,
           camelize: false,
           description: "The team member to create."
  argument :user_con_profile_id,
           ID,
           required: false,
           camelize: true,
           description: "The ID of the user profile to make a team member."

  attr_reader :event

  define_authorization_check do |args|
    @event = convention.events.find(args[:event_id])
    policy(TeamMember.new(event:)).create?
  end

  def resolve(**args)
    user_con_profile = convention.user_con_profiles.find(args[:user_con_profile_id])
    result =
      CreateTeamMemberService.new(
        event:,
        user_con_profile:,
        team_member_attrs: args[:team_member].to_h,
        provide_ticket_type_id: args[:provide_ticket_type_id]
      ).call!

    {
      team_member: result.team_member,
      ticket: result.ticket,
      converted_signups: result.converted_signups,
      move_results: result.move_results
    }
  end
end
