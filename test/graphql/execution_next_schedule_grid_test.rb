# frozen_string_literal: true
require "test_helper"

# Runs the schedule grid's real query on both engines
class ExecutionNextScheduleGridTest < ActiveSupport::TestCase
  include ExecutionEngineComparisonHelper

  QUERY =
    JSON.parse(Rails.root.join("app/graphql/graphql_operations_generated.json").read).dig(
      "ScheduleGridEventsQuery",
      "document"
    )

  let(:convention) { create(:convention, starts_at: Time.utc(2026, 6, 1), ends_at: Time.utc(2026, 6, 4)) }
  let(:attendee) { create(:user_con_profile, convention:) }
  let(:team_member) { create(:user_con_profile, convention:) }
  let(:admin) { create(:user_con_profile, convention:, user: create(:site_admin)) }
  let(:event_category) { create(:event_category, convention:) }
  let(:events) { create_list(:event, 3, convention:, event_category:, short_blurb: "A **great** event") }

  # A Markdown answer that only team members may read
  def add_team_member_only_form_item
    form = event_category.event_form
    section = form.form_sections.create!(title: "Details", position: 1)
    section.form_items.create!(
      identifier: "secret_notes",
      item_type: "free_text",
      position: 1,
      visibility: "team_member",
      properties: {
        "identifier" => "secret_notes",
        "caption" => "Secret notes",
        "lines" => 3,
        "format" => "markdown"
      }
    )
  end

  before do
    add_team_member_only_form_item
    events.each { |event| event.update!(additional_info: { "secret_notes" => "The *butler* did it" }) }
    events.each_with_index do |event, index|
      run = create(:run, event:, starts_at: convention.starts_at + index.hours, rooms: [create(:room, convention:)])
      create(:signup, run:, user_con_profile: attendee)
      create(:signup, run:, user_con_profile: create(:user_con_profile, convention:))
      create(:signup_ranked_choice, target_run: run, user_con_profile: attendee)
      create(:event_rating, event:, user_con_profile: attendee, rating: 1)
    end
    create(:team_member, event: events.first, user_con_profile: team_member)
  end

  def context_for(profile)
    request_convention = Convention.find(convention.id)
    user = profile && UserConProfile.find(profile.id).user

    ActiveSupport::TestCase::TestGraphqlContext.new(
      convention: request_convention,
      user_con_profile: profile && UserConProfile.find(profile.id),
      current_user: user,
      pundit_user: AuthorizationInfo.cast(user),
      timezone_for_request: ActiveSupport::TimeZone["UTC"]
    )
  end

  def grid_seen_by(profile)
    variables = {
      "start" => convention.starts_at.iso8601,
      "finish" => convention.ends_at.iso8601,
      "fetchFormItemIdentifiers" => %w[title secret_notes],
      "filters" => {
      }
    }

    data = assert_schema_engines_agree(QUERY, variables:) { context_for(profile) }
    data.dig("convention", "events")
  end

  def secret_notes(event)
    JSON.parse(event["form_response_attrs_json_with_rendered_markdown"]).fetch("secret_notes")
  end

  it "agrees for someone who isn't logged in" do
    seen = grid_seen_by(nil)

    assert_equal 3, seen.size
    assert_equal([], seen.map { |event| secret_notes(event) }.grep_v(/only visible to team members/))
    assert(seen.none? { |event| secret_notes(event).include?("butler") })
    assert(seen.all? { |event| event["short_blurb_html"].include?("<strong>great</strong>") })
    assert(seen.all? { |event| event["runs"].first["room_names"].size == 1 })
    assert(seen.all? { |event| event["runs"].first["my_signups"].empty? })
    assert(seen.all? { |event| event["runs"].first["confirmed_signup_count"] == 2 })
    assert(seen.all? { |event| event["runs"].first["grouped_signup_counts"].sum { |group| group["count"] } == 2 })
  end

  it "agrees for an attendee with signups, choices and ratings" do
    seen = grid_seen_by(attendee)

    assert(seen.all? { |event| event["my_rating"] == 1 })
    assert(seen.all? { |event| event["runs"].first["my_signups"].size == 1 })
    assert(seen.all? { |event| event["runs"].first["my_signup_ranked_choices"].size == 1 })
  end

  it "agrees for a team member, who can read the hidden answer for their own event" do
    seen = grid_seen_by(team_member)

    readable, hidden = seen.partition { |event| event["id"] == events.first.id.to_s }
    assert_includes secret_notes(readable.first), "<em>butler</em>"
    assert_equal 2, hidden.size
    assert(hidden.none? { |event| secret_notes(event).include?("butler") })
  end

  it "agrees for a site admin" do
    assert_equal 3, grid_seen_by(admin).size
  end
end
