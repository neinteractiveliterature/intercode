# frozen_string_literal: true
class Mutations::CreateRun < Mutations::BaseMutation
  description "Create a new run."
  field :run, Types::RunType, hash_key: :run, null: false, description: "The run that was created."

  argument :event_id, ID, required: false, camelize: true, description: "The ID of the event."
  argument :run, Types::RunInputType, required: true, description: "The run to create."

  attr_reader :event

  define_authorization_check do |args|
    @event = convention.events.find(args[:event_id])
    policy(Run.new(event:)).create?
  end

  def resolve(**args)
    run = event.runs.create!(args[:run].to_h.merge(updated_by: current_user))

    { run: }
  end
end
