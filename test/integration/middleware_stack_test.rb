# frozen_string_literal: true
require "test_helper"

# What API mode leaves out, and the app adds back
class MiddlewareStackTest < ActiveSupport::TestCase
  let(:stack) { Rails.application.middleware.map(&:klass) }

  it "runs in API mode" do
    assert Rails.application.config.api_only
  end

  it "has cookies and then sessions, both ahead of Warden" do
    positions =
      [ActionDispatch::Cookies, ActionDispatch::Session::ActiveRecordStore, Warden::Manager].map do |klass|
        stack.index(klass)
      end

    assert_equal positions.compact.sort, positions
  end

  it "cleans up uploads' temporary files" do
    assert_includes stack, Rack::TempfileReaper
  end

  # Devise and Doorkeeper call request.flash, which doesn't exist in production without this
  it "has flash messages" do
    assert_includes stack, ActionDispatch::Flash
  end
end
