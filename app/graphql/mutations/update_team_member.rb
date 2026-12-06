# frozen_string_literal: true
class Mutations::UpdateTeamMember < Mutations::BaseMutation
  description "Update an existing team member."
  field :team_member,
        Types::TeamMemberType,
        hash_key: :team_member,
        null: false,
        description: "The team member that was updated."

  argument :id, ID, required: false, description: "The ID of the team member to update."
  argument :team_member,
           Types::TeamMemberInputType,
           required: true,
           camelize: false,
           description: "The new attributes for the team member."

  load_and_authorize_model_with_id TeamMember, :id, :update

  def resolve(**args)
    team_member.update!(args[:team_member].to_h.merge(updated_by: user_con_profile.user))

    { team_member: }
  end
end
