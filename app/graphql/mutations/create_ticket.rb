# frozen_string_literal: true
class Mutations::CreateTicket < Mutations::BaseMutation
  description "Create a new ticket."
  field :ticket, Types::TicketType, hash_key: :ticket, null: false, description: "The ticket that was created."

  argument :ticket, Types::TicketInputType, required: true, description: "The ticket to create."
  argument :user_con_profile_id,
           ID,
           required: false,
           camelize: true,
           description: "The ID of the user profile to create a ticket for."

  attr_reader :ticket_profile

  define_authorization_check do |args|
    @ticket_profile = convention.user_con_profiles.find(args[:user_con_profile_id])
    policy(Ticket.new(user_con_profile: ticket_profile)).create?
  end

  def resolve(**args)
    ticket = ticket_profile.create_ticket!(args[:ticket].to_h)

    { ticket: }
  end
end
