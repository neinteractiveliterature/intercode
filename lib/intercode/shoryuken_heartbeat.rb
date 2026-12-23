# frozen_string_literal: true

module Intercode
  # Lets a container health check tell that Shoryuken is still polling its queues: there is one file per queue, touched
  # every time Shoryuken goes to fetch from it. A file that stops getting newer means that queue's loop is stuck.
  class ShoryukenHeartbeat
    DIRECTORY = "/tmp/shoryuken-heartbeat"

    def initialize(directory = DIRECTORY)
      @directory = Pathname.new(directory)
    end

    # Creates every queue's file up front, so that a queue which never gets polled goes stale too
    def start(queue_names)
      FileUtils.rm_rf(@directory)
      FileUtils.mkdir_p(@directory)
      queue_names.each { |queue_name| beat(queue_name) }
    end

    def beat(queue_name)
      FileUtils.touch(@directory.join(queue_name))
    end
  end
end
