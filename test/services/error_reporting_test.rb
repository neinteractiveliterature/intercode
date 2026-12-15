# frozen_string_literal: true
require "test_helper"

class ErrorReportingTest < ActiveSupport::TestCase
  # Mimics the bits of Sentry::Scope that ErrorReporting uses, so the method names have to match Sentry's
  class RecordingScope
    attr_reader :contexts, :tags, :fingerprint

    # rubocop:disable Naming/AccessorMethodName

    def set_context(name, value)
      (@contexts ||= {})[name] = value
    end

    def set_tags(tags)
      @tags = tags
    end

    def set_fingerprint(fingerprint)
      @fingerprint = fingerprint
    end
    # rubocop:enable Naming/AccessorMethodName
  end

  def report_to_sentry(error, **)
    scope = RecordingScope.new
    captured = []
    with_scope = ->(&block) { block.call(scope) }

    Sentry.stub(:initialized?, true) do
      Sentry.stub(:with_scope, with_scope) do
        Sentry.stub(:capture_exception, ->(exception, **options) { captured << [exception, options] }) do
          ErrorReporting.error(error, **)
        end
      end
    end

    [scope, captured]
  end

  it "sets the Sentry fingerprint and tags, and keeps them out of the extra context" do
    error = StandardError.new("boom")

    scope, captured = report_to_sentry(error, operation: "thing", tags: { a: "b" }, fingerprint: %w[x y])

    assert_equal %w[x y], scope.fingerprint
    assert_equal({ a: "b" }, scope.tags)
    assert_equal({ operation: "thing" }, scope.contexts["extra"])
    assert_equal [[error, { level: :error }]], captured
  end

  it "leaves the fingerprint alone when none is given" do
    scope, = report_to_sentry(StandardError.new("boom"), operation: "thing")

    assert_nil scope.fingerprint
  end
end
