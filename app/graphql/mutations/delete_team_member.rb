# frozen_string_literal: true
class Mutations::DeleteTeamMember < Mutations::BaseMutation
  description "Delete a team member."
  field :team_member,
        Types::TeamMemberType,
        hash_key: :team_member,
        null: false,
        description: "The team member that was deleted."

  argument :id, ID, required: false, description: "The ID of the team member to delete."

  load_and_authorize_model_with_id TeamMember, :id, :destroy

  def resolve(**_args)
    team_member.destroy!
    { team_member: }
  end
end
