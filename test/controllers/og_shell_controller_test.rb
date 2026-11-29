# frozen_string_literal: true
require "test_helper"

class OgShellControllerTest < ActionDispatch::IntegrationTest
  let(:convention) { create(:convention, :with_standard_content, name: "Cats & Dogs Con") }

  before { host! convention.domain }

  def with_env(values)
    original = values.keys.index_with { |key| ENV.fetch(key, nil) }
    values.each { |key, value| ENV[key] = value }
    yield
  ensure
    original.each { |key, value| ENV[key] = value }
  end

  def meta_content(attribute, value)
    css_select("meta[#{attribute}='#{value}']").first&.[]("content")
  end

  it "describes an event by its title and short blurb, as plain text" do
    event = create(:event, convention:, title: 'The "Big" <Show>', short_blurb: "<p>Fun &amp; <em>games</em></p>")

    get "/og-shell", params: { path: "/events/#{event.id}" }

    assert_response :ok
    assert_equal "text/html", response.media_type
    assert_select "title", text: 'The "Big" <Show>'
    assert_equal 'The "Big" <Show>', meta_content("property", "og:title")
    assert_equal "Fun & games", meta_content("name", "description")
    assert_equal "Fun & games", meta_content("property", "og:description")
    assert_equal "http://#{convention.domain}/events/#{event.id}", meta_content("property", "og:url")
    assert_equal "website", meta_content("property", "og:type")
    assert_select "link[rel='canonical'][href='http://#{convention.domain}/events/#{event.id}']"
  end

  it "describes a CMS page by its name and the convention's" do
    page = create(:page, parent: convention, name: "Hotel & travel", slug: "hotel")
    page.update_columns(cached_og_description: "Stay with us") # rubocop:disable Rails/SkipsModelValidations

    get "/og-shell", params: { path: "/pages/hotel" }

    assert_select "title", text: "Hotel & travel - Cats & Dogs Con"
    assert_equal "Hotel & travel", meta_content("property", "og:title")
    assert_equal "Stay with us", meta_content("property", "og:description")
  end

  it "falls back to the convention's name" do
    get "/og-shell", params: { path: "/signup_moderation" }

    assert_select "title", text: "Cats & Dogs Con"
    assert_equal "Cats & Dogs Con", meta_content("property", "og:title")
    assert_nil meta_content("property", "og:image")
  end

  it "includes the convention's Open Graph image" do
    convention.open_graph_image.attach(
      io: StringIO.new("not really a png"),
      filename: "og.png",
      content_type: "image/png"
    )

    with_env("UPLOADS_HOST" => "uploads.example.com") { get "/og-shell" }

    assert_includes meta_content("property", "og:image"), "uploads.example.com"
    assert_includes meta_content("property", "og:image"), "og.png"
  end
end
