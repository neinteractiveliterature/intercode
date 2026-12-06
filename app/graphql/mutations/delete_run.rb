# frozen_string_literal: true
class Mutations::DeleteRun < Mutations::BaseMutation
  description "Delete a run."
  field :run, Types::RunType, hash_key: :run, null: false, description: "The run that was deleted."

  argument :id, ID, required: false, description: "The ID of the run to delete."

  load_and_authorize_model_with_id Run, :id, :destroy

  def resolve(**_args)
    run.destroy!
    { run: }
  end
end
