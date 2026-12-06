# frozen_string_literal: true
class Mutations::UpdateRun < Mutations::BaseMutation
  description "Update an existing run."
  field :run, Types::RunType, hash_key: :run, null: false, description: "The run that was updated."

  argument :id, ID, required: false, description: "The ID of the run to update."
  argument :run, Types::RunInputType, required: true, description: "The new attributes for the run."

  load_and_authorize_model_with_id Run, :id, :update

  def resolve(**args)
    run.update!(args[:run].to_h.merge(updated_by: current_user))

    { run: }
  end
end
