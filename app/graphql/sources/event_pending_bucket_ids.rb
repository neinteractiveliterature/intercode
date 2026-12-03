# frozen_string_literal: true
class Sources::EventPendingBucketIds < GraphQL::Dataloader::Source
  def fetch(events)
    bucket_ids = Event.bucket_ids_with_pending_signups_or_requests(events.map(&:id))
    events.map { |event| bucket_ids.fetch(event.id, []) }
  end
end
