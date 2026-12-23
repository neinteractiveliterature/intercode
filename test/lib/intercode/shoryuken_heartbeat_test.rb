# frozen_string_literal: true

require "test_helper"

class Intercode::ShoryukenHeartbeatTest < ActiveSupport::TestCase
  setup do
    @directory = File.join(Dir.mktmpdir, "heartbeat")
    @heartbeat = Intercode::ShoryukenHeartbeat.new(@directory)
  end

  teardown { FileUtils.rm_rf(File.dirname(@directory)) }

  test "starting creates a file for each queue and removes leftover ones" do
    FileUtils.mkdir_p(@directory)
    FileUtils.touch(File.join(@directory, "old_queue"))

    @heartbeat.start(%w[default mailers])

    assert_equal %w[default mailers], Dir.children(@directory).sort
  end

  test "beating updates only that queue's file" do
    @heartbeat.start(%w[default mailers])
    an_hour_ago = 1.hour.ago.to_time
    Dir.children(@directory).each { |name| File.utime(an_hour_ago, an_hour_ago, File.join(@directory, name)) }

    @heartbeat.beat("default")

    assert_operator File.mtime(File.join(@directory, "default")), :>, 1.minute.ago
    assert_operator File.mtime(File.join(@directory, "mailers")), :<, 30.minutes.ago
  end
end
