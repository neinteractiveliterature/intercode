# frozen_string_literal: true
require "test_helper"

describe Types::PrintableReportsType do
  let(:convention) { create(:convention) }
  # Only read_reports: no permission to read signup details or attendee profiles
  let(:reports_reader) do
    profile = create(:user_con_profile, convention:)
    staff_position = create(:staff_position, convention:)
    staff_position.user_con_profiles << profile
    staff_position.permissions.create!(permission: "read_reports", model: convention)
    profile
  end
  let(:event) do
    create(
      :event,
      convention:,
      title: "Dog Show",
      private_signup_list: true,
      registration_policy:
        RegistrationPolicy.build_from_hash(
          buckets: [
            { key: "dogs", name: "Dogs", slots_limited: true, minimum_slots: 1, total_slots: 3 },
            { key: "cats", name: "Cats", slots_limited: true, minimum_slots: 1, total_slots: 1 }
          ]
        )
    )
  end
  let(:event_run) { create(:run, event:) }
  let(:dogs_bucket) { bucket_with_key(event.registration_policy, "dogs") }

  def attendee(first_name, last_name)
    create(:user_con_profile, convention:, first_name:, last_name:, nickname: nil)
  end

  def signup(profile, **attrs)
    create(:signup, run: event_run, user_con_profile: profile, **attrs)
  end

  def printable(selection, variables: {}, user_con_profile: reports_reader)
    query = <<~GRAPHQL
      query#{"($id: ID!)" if variables.key?("id")} {
        conventionByRequestHost { reports { printable { #{selection} } } }
      }
    GRAPHQL

    execute_graphql_query(query, user_con_profile:, variables:, context_attrs: { convention: }).dig(
      "data",
      "conventionByRequestHost",
      "reports",
      "printable"
    )
  end

  it "reports confirmed and waitlisted signups for each run" do
    signup(attendee("Zelda", "Zimmer"), bucket_id: dogs_bucket.id)
    signup(attendee("Alice", "Abbott"), bucket_id: dogs_bucket.id)
    signup(attendee("Wanda", "Waits"), state: "waitlisted", bucket_id: nil, requested_bucket_id: dogs_bucket.id)

    result = printable(<<~GRAPHQL)
      events {
        title
        buckets { name total_slots }
        runs {
          confirmed_count
          confirmed_buckets_description
          confirmed_signups { name_inverted }
          waitlist_count
          waitlisted_signups { name_inverted requested_bucket_name }
          available_slot_count
        }
      }
    GRAPHQL

    run_report = result.dig("events", 0, "runs", 0)
    assert_equal 2, run_report["confirmed_count"]
    assert_equal "Cats: 0, Dogs: 2", run_report["confirmed_buckets_description"]
    assert_equal(["Abbott, Alice", "Zimmer, Zelda"], run_report["confirmed_signups"].pluck("name_inverted"))
    assert_equal(
      [{ "name_inverted" => "Waits, Wanda", "requested_bucket_name" => "Dogs" }],
      run_report["waitlisted_signups"]
    )
    assert_equal 2, run_report["available_slot_count"]
  end

  it "leaves volunteer events out of the event report and lists them separately" do
    category = create(:event_category, convention:, name: "Volunteer event")
    volunteer_event = create(:event, convention:, event_category: category, title: "Registration desk")
    create(:run, event: volunteer_event)

    result = printable("events { title } volunteer_events { title runs { has_signups signup_names } }")

    assert_empty result["events"]
    assert_equal "Registration desk", result.dig("volunteer_events", 0, "title")
    assert_equal({ "has_signups" => false, "signup_names" => [] }, result.dig("volunteer_events", 0, "runs", 0))
  end

  it "schedules runs by time and by room" do
    room = create(:room, convention:, name: "Ballroom")
    event_run.rooms << room

    result = printable("events_by_time { event_title rooms { name } } rooms { name runs { event_title } }")

    assert_equal [{ "event_title" => "Dog Show", "rooms" => [{ "name" => "Ballroom" }] }], result["events_by_time"]
    assert_equal [{ "name" => "Ballroom", "runs" => [{ "event_title" => "Dog Show" }] }], result["rooms"]
  end

  it "reports one attendee's signups and the events they run" do
    profile = attendee("Tess", "Teamer")
    create(:team_member, event:, user_con_profile: profile)
    signup(profile, bucket_id: dogs_bucket.id)
    signup(profile, state: "withdrawn", bucket_id: nil)

    result = printable(<<~GRAPHQL, variables: { "id" => profile.id.to_s })
      attendee(userConProfileId: $id) {
        name_inverted
        signups { state run { event_title } }
        team_member_events { title team_member_names }
      }
    GRAPHQL

    assert_equal "Teamer, Tess", result.dig("attendee", "name_inverted")
    assert_equal(
      [{ "state" => "confirmed", "run" => { "event_title" => "Dog Show" } }],
      result.dig("attendee", "signups")
    )
    assert_equal [{ "title" => "Dog Show", "team_member_names" => ["Tess Teamer"] }],
                 result.dig("attendee", "team_member_events")
  end

  it "pages through ticketed attendees in name order" do
    [%w[Carol Cole], %w[Alice Abbott], %w[Bob baker]].each do |first_name, last_name|
      create(:ticket, user_con_profile: attendee(first_name, last_name))
    end
    attendee("No", "Ticket")

    names =
      [1, 2].map do |page|
        result = printable("attendees_paginated(page: #{page}, per_page: 2) { total_pages entries { name_inverted } }")
        assert_equal 2, result.dig("attendees_paginated", "total_pages")
        result.dig("attendees_paginated", "entries").pluck("name_inverted")
      end

    assert_equal [["Abbott, Alice", "baker, Bob"], ["Cole, Carol"]], names
  end

  it "does not let people without read_reports see the reports" do
    assert_raises(ActiveSupport::TestCase::GraphqlTestExecutionError) do
      printable("events { title }", user_con_profile: create(:user_con_profile, convention:))
    end
  end
end
