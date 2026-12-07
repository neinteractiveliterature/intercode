# frozen_string_literal: true

require "test_helper"

describe Intercode::Liquid::Tags::AssignGraphqlResult do
  let(:convention) { create(:convention, name: "Fix Con") }

  # The kind of context used when there's no web request: search indexing, link previews, notifications
  let(:rendering_context) do
    CmsRenderingContext.new(
      cms_parent: convention,
      controller: nil,
      timezone: ActiveSupport::TimeZone["UTC"],
      assigns: {
        "convention" => convention
      }
    )
  end

  def render_with_query(query, template)
    create(:cms_graphql_query, parent: convention, identifier: "my_query", query:)
    page = create(:page, parent: convention, content: "{% assign_graphql_result result = my_query %}#{template}")
    rendering_context.render_page_content(page)
  end

  it "runs the query without a web request" do
    output =
      render_with_query("query { conventionByRequestHost { name } }", "{{ result.conventionByRequestHost.name }}")

    assert_equal "Fix Con", output
  end

  it "runs the query as a signed-out visitor" do
    output =
      render_with_query(
        "query { currentUser { id } currentAbility { can_update_convention } }",
        "[{{ result.currentUser.id }}] {{ result.currentAbility.can_update_convention }}"
      )

    assert_equal "[] false", output
  end

  it "puts what the query returns into the page's search index" do
    create(
      :cms_graphql_query,
      parent: convention,
      identifier: "my_query",
      query: "query { conventionByRequestHost { name } }"
    )
    content = "{% assign_graphql_result result = my_query %}Welcome to {{ result.conventionByRequestHost.name }}"
    page = create(:page, parent: convention, content:)

    assert_includes page.pg_search_document.reload.content, "Welcome to Fix Con"
  end
end
