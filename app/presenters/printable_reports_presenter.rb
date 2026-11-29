# frozen_string_literal: true
# The data behind the printable reports. Access is checked once, for the convention (see
# ConventionPolicy#view_reports?), so this hands out plain objects holding only what the reports print, rather than
# records that have their own policies.
class PrintableReportsPresenter
  NON_PRINTING_EVENT_CATEGORY_NAME = "Filler event"

  ScheduleRun = Data.define(:id, :starts_at, :ends_at, :title_suffix, :event_title, :rooms)
  RoomSchedule = Data.define(:id, :name, :runs)
  AttendeeSignup = Data.define(:id, :state, :run)
  Bucket = Data.define(:id, :name, :slots_limited, :minimum_slots, :total_slots)
  EventSignup = Data.define(:id, :name_inverted, :counted, :requested_bucket_name)
  EventRun =
    Data.define(
      :id,
      :starts_at,
      :title_suffix,
      :room_names,
      :confirmed_count,
      :confirmed_buckets_description,
      :confirmed_signups,
      :waitlist_count,
      :waitlisted_signups,
      :available_slot_count
    )
  Event = Data.define(:id, :title, :team_member_heading, :team_member_names, :buckets, :runs)
  VolunteerRun = Data.define(:id, :starts_at, :has_signups, :signup_names)
  VolunteerEvent = Data.define(:id, :title, :runs)

  class Attendee
    attr_reader :id, :name_inverted

    def initialize(presenter, user_con_profile)
      @presenter = presenter
      @user_con_profile = user_con_profile
      @id = user_con_profile.id
      @name_inverted = user_con_profile.name_inverted
    end

    def signups
      @user_con_profile
        .signups
        .reject(&:withdrawn?)
        .sort_by { |signup| signup.run.starts_at }
        .map do |signup|
          AttendeeSignup.new(id: signup.id, state: signup.state, run: @presenter.schedule_run(signup.run))
        end
    end

    def team_member_events
      @presenter.team_member_events(@user_con_profile)
    end
  end

  attr_reader :convention

  def initialize(convention)
    @convention = convention
  end

  def events_by_time
    event_ids =
      convention
        .events
        .joins(:event_category)
        .where.not(event_categories: { name: NON_PRINTING_EVENT_CATEGORY_NAME })
        .active
        .select(:id)

    convention
      .runs
      .where(event_id: event_ids)
      .includes(:event, :rooms)
      .sort_by { |run| [run.starts_at, run.event.title, run.title_suffix.to_s] }
      .map { |run| schedule_run(run) }
  end

  def rooms
    convention
      .rooms
      .includes(runs: %i[event rooms])
      .sort_by { |room| room.name.to_s.downcase }
      .map do |room|
        RoomSchedule.new(id: room.id, name: room.name, runs: room.runs.sort_by(&:starts_at).map { schedule_run(it) })
      end
  end

  def events
    event_reports(
      convention.events.regular.active.where.not(event_category_id: volunteer_event_category_ids).order_by_title
    )
  end

  def volunteer_events
    scope =
      convention
        .events
        .where(event_category_id: volunteer_event_category_ids)
        .active
        .includes(runs: { signups: :user_con_profile })
        .order_by_title

    scope.map do |event|
      VolunteerEvent.new(
        id: event.id,
        title: event.title,
        runs: event.runs.sort_by(&:starts_at).map { |run| volunteer_run(run) }
      )
    end
  end

  def attendee(user_con_profile_id:)
    Attendee.new(self, attendee_scope(convention.user_con_profiles).find(user_con_profile_id))
  end

  # Everyone with a ticket, sorted by name. The whole list is sorted before it's split into pages, so that the order
  # doesn't depend on how the database collates names.
  def attendees_paginated(page: nil, per_page: nil)
    page ||= 1
    per_page = (per_page || 100).clamp(1, 200)
    names = convention.user_con_profiles.joins(:ticket).select(:id, :first_name, :last_name, :nickname)
    sorted_ids = names.to_a.sort_by { |profile| [profile.name_inverted.downcase, profile.id] }.map(&:id)

    WillPaginate::Collection.create(page, per_page, sorted_ids.size) do |pager|
      page_ids = sorted_ids.slice(pager.offset, pager.per_page) || []
      profiles_by_id = attendee_scope(UserConProfile.where(id: page_ids)).index_by(&:id)
      pager.replace(page_ids.map { |id| Attendee.new(self, profiles_by_id.fetch(id)) })
    end
  end

  def team_member_events(user_con_profile)
    event_reports(
      ::Event
        .where(id: TeamMember.where(user_con_profile_id: user_con_profile.id).select(:event_id))
        .where.not(event_category_id: volunteer_event_category_ids)
        .active
        .order_by_title
    )
  end

  def schedule_run(run)
    ScheduleRun.new(
      id: run.id,
      starts_at: run.starts_at,
      ends_at: run.ends_at,
      title_suffix: run.title_suffix,
      event_title: run.event.title,
      rooms: run.rooms.to_a
    )
  end

  private

  def volunteer_event_category_ids
    @volunteer_event_category_ids ||= convention.event_categories.where("name ilike '%volunteer%'").pluck(:id)
  end

  def attendee_scope(scope)
    scope.includes(signups: { run: %i[rooms event] })
  end

  def event_reports(scope)
    events =
      scope.includes(
        :event_category,
        registration_policy: :buckets,
        team_members: :user_con_profile,
        runs: [:rooms, { signups: %i[user_con_profile requested_bucket] }]
      ).to_a
    signup_counts = SignupCountPresenter.for_runs(events.flat_map { |event| event.runs.to_a })

    events.map { |event| event_report(event, signup_counts) }
  end

  def event_report(event, signup_counts)
    Event.new(
      id: event.id,
      title: event.title,
      team_member_heading: event.event_category.team_member_name.titleize.pluralize,
      team_member_names: event.team_members.map(&:name),
      buckets: event.registration_policy.buckets.map { |bucket| bucket_report(bucket) },
      runs: event.runs.sort_by(&:starts_at).map { |run| event_run(run, signup_counts.fetch(run.id)) }
    )
  end

  def bucket_report(bucket)
    Bucket.new(
      id: bucket.id,
      name: bucket.name,
      slots_limited: bucket.slots_limited?,
      minimum_slots: bucket.minimum_slots,
      total_slots: bucket.total_slots
    )
  end

  def event_run(run, signup_counts)
    EventRun.new(
      id: run.id,
      starts_at: run.starts_at,
      title_suffix: run.title_suffix,
      room_names: run.rooms.map(&:name).sort,
      confirmed_count: signup_counts.confirmed_count,
      confirmed_buckets_description: confirmed_buckets_description(signup_counts),
      confirmed_signups: confirmed_signups(run),
      waitlist_count: signup_counts.waitlist_count,
      waitlisted_signups: waitlisted_signups(run),
      available_slot_count: run.available_slots_by_bucket_id.values.compact.sum
    )
  end

  def confirmed_buckets_description(signup_counts)
    signup_counts.bucket_descriptions_text("confirmed") if signup_counts.buckets.size > 1
  end

  def confirmed_signups(run)
    run.signups.select(&:confirmed?).sort_by { |signup| sortable_name(signup) }.map { |signup| event_signup(signup) }
  end

  def waitlisted_signups(run)
    run.signups.select(&:waitlisted?).sort_by(&:created_at).map { |signup| event_signup(signup) }
  end

  def event_signup(signup)
    EventSignup.new(
      id: signup.id,
      name_inverted: signup.user_con_profile.name_inverted,
      counted: !!signup.counted?,
      requested_bucket_name: signup.requested_bucket&.name
    )
  end

  def volunteer_run(run)
    names =
      run
        .signups
        .select(&:occupying_slot?)
        .sort_by { |signup| sortable_name(signup) }
        .map { |signup| signup.user_con_profile.name_inverted }

    VolunteerRun.new(id: run.id, starts_at: run.starts_at, has_signups: run.signups.any?, signup_names: names)
  end

  def sortable_name(signup)
    signup.user_con_profile.name_inverted.downcase
  end
end
