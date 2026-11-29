# frozen_string_literal: true
# The minimal HTML document that crawlers get instead of the SPA: just a title and Open Graph tags for whatever is at a
# URL. Built here rather than from a view template, so that it doesn't need a controller that renders views.
class OpenGraphDocumentPresenter
  include ActionView::Helpers::OutputSafetyHelper
  include ActionView::Helpers::TagHelper
  include ActionView::Helpers::SanitizeHelper

  attr_reader :url, :convention, :event, :page, :image_url

  def initialize(url:, convention: nil, event: nil, page: nil, image_url: nil)
    @url = url
    @convention = convention
    @event = event
    @page = page
    @image_url = image_url
  end

  def to_html
    head =
      safe_join(
        [
          tag.meta("http-equiv": "Content-Type", content: "text/html; charset=UTF-8"),
          *subject_tags,
          open_graph_tag("url", url),
          open_graph_tag("type", "website"),
          (open_graph_tag("image", image_url) if image_url),
          tag.link(rel: "canonical", href: url)
        ].compact,
        "\n"
      )

    safe_join(["<!DOCTYPE html>".html_safe, tag.html(safe_join([tag.head(head), tag.body]))], "\n")
  end

  private

  def open_graph_tag(property, content)
    tag.meta(property: "og:#{property}", content:)
  end

  def description_tags(description)
    [tag.meta(name: "description", content: description), open_graph_tag("description", description)]
  end

  # The tags describing what's at the URL, from the most specific thing known about it
  def subject_tags
    return event_tags if event
    return page_tags if page
    return tag.title(convention.name), open_graph_tag("title", convention.name) if convention

    []
  end

  def event_tags
    [tag.title(event.title), open_graph_tag("title", event.title), *description_tags(strip_tags(event.short_blurb))]
  end

  def page_tags
    title = convention ? "#{page.name} - #{convention.name}" : page.name
    description = page.cached_og_description

    [tag.title(title), open_graph_tag("title", page.name), *(description_tags(description) if description.present?)]
  end
end
