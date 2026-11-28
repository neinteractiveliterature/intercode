# frozen_string_literal: true
require "test_helper"

# Runs the app's own queries for the busiest pages on both engines, as different kinds of viewer
class ExecutionNextPageQueriesTest < ActiveSupport::TestCase
  include ExecutionEngineComparisonHelper

  OPERATIONS = JSON.parse(Rails.root.join("app/graphql/graphql_operations_generated.json").read).freeze

  let(:convention) { create(:convention) }
  let(:event) { create(:event, convention:) }
  let(:the_run) { create(:run, event:) }
  let(:attendee) { create(:user_con_profile, convention:) }
  let(:team_member) { create(:user_con_profile, convention:) }
  let(:staff) { create(:user_con_profile, convention:) }
  let(:admin) { create(:user_con_profile, convention:, user: create(:site_admin)) }
  let(:viewers) { [nil, attendee, team_member, staff, admin] }

  before do
    create(:root_site)
    event.event_category.event_form.update!(title: "Event form")
    layout = create(:cms_layout, parent: convention, content: "{{ content_for_navbar }}{{ content_for_layout }}")
    page = create(:page, parent: convention, content: "Welcome to {{ convention.name }}")
    convention.update!(default_layout: layout, root_page: page)
    create(:team_member, event:, user_con_profile: team_member)
    create(:signup, run: the_run, user_con_profile: attendee)
    position = create(:staff_position, convention:, user_con_profiles: [staff])
    %w[update_pages read_orders read_tickets].each do |permission|
      position.permissions.create!(permission:, convention:)
    end
    position.permissions.create!(permission: "update_events", event_category: event.event_category)
  end

  def context_for(profile)
    request_convention = Convention.find(convention.id)
    viewer = profile && UserConProfile.find(profile.id)
    renderer =
      CmsRenderingContext.new(cms_parent: request_convention, controller: nil, timezone: ActiveSupport::TimeZone["UTC"])

    ActiveSupport::TestCase::TestGraphqlContext.new(
      convention: request_convention,
      user_con_profile: viewer,
      current_user: viewer&.user,
      pundit_user: AuthorizationInfo.cast(viewer&.user),
      cms_rendering_context: renderer,
      cadmus_renderer: renderer.cadmus_renderer,
      timezone_for_request: ActiveSupport::TimeZone["UTC"]
    )
  end

  def agree_for_every_viewer(operation, variables = {})
    viewers.map do |profile|
      assert_schema_engines_agree(OPERATIONS.dig(operation, "document"), variables:) { context_for(profile) }
    end
  end

  it "agrees on the app layout query" do
    results = agree_for_every_viewer("AppRootLayoutQuery", { "path" => "/" })

    assert(results.all? { |data| data.dig("cmsParentByRequestHost", "effectiveCmsLayout", "content_html").present? })
  end

  it "agrees on the app root query" do
    results = agree_for_every_viewer("AppRootQuery")

    assert_equal 5, results.size
  end

  it "agrees on the event page query" do
    results = agree_for_every_viewer("EventPageQuery", { "eventId" => event.id.to_s })

    assert(results.all? { |data| data.dig("convention", "event", "title") == event.title })
  end

  it "agrees on the CMS page query" do
    results = agree_for_every_viewer("CmsPageQuery", { "rootPage" => true })

    assert(results.all? { |data| data.dig("cmsParent", "cmsPage", "content_html").include?(convention.name) })
  end

  # Not converted yet, but it shares a helper with content_html, which is
  it "still renders a layout with placeholders on the original engine" do
    query = "{ cmsParentByRequestHost { defaultLayout { content_html_with_placeholders } } }"

    result = IntercodeSchema.execute_legacy(query, context: context_for(admin)).to_h

    assert_nil result["errors"]
  end

  # Permission checks, so every one of them is compared for every viewer
  it "agrees on every Ability field" do
    targets = {
      "event_id" => event.id,
      "event_proposal_id" => create(:event_proposal, convention:).id,
      "ticket_id" => create(:ticket, user_con_profile: attendee).id,
      "user_con_profile_id" => attendee.id,
      "signup_id" => convention.signups.first&.id || create(:signup, run: the_run, user_con_profile: attendee).id
    }
    selection =
      IntercodeSchema.types["Ability"].fields.values.map do |field|
        args = field.arguments.keys.map { |name| "#{name}: \"#{targets.fetch(name.underscore)}\"" }
        args.empty? ? field.graphql_name : "#{field.graphql_name}(#{args.join(", ")})"
      end

    answers =
      viewers.map do |profile|
        assert_schema_engines_agree("{ currentAbility { #{selection.join(" ")} } }") { context_for(profile) }[
          "currentAbility"
        ]
      end

    assert_equal selection.size, answers.first.size
    assert_operator answers.last.values.count(true), :>, answers.first.values.count(true)
  end
end
