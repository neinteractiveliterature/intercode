# frozen_string_literal: true
class Mutations::CreateMultipleRuns < Mutations::BaseMutation
  description "Create a new multiple runs."
  field :runs, [Types::RunType], hash_key: :runs, null: false, description: "The runs that were created."

  argument :event_id, ID, required: false, camelize: true, description: "The ID of the event."
  argument :runs, [Types::RunInputType], required: true, description: "The runs to create."

  attr_reader :event

  define_authorization_check do |args|
    @event = convention.events.find(args[:event_id])
    policy(Run.new(event:)).create?
  end

  def resolve(**args)
    run_attrs_hashes =
      args[:runs].map do |run|
        {
          starts_at: run.starts_at,
          title_suffix: run.title_suffix,
          schedule_note: run.schedule_note,
          room_ids: run.room_ids,
          updated_by: current_user
        }
      end
    runs = event.runs.create!(run_attrs_hashes)

    { runs: }
  end
end
