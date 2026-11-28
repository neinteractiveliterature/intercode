# frozen_string_literal: true
require "test_helper"

class Queries::UserConProfileFormResponseAttrsTest < ActiveSupport::TestCase
  FIELDS = %w[form_response_attrs_json form_response_attrs_json_with_rendered_markdown].freeze
  PRIVATE_ITEMS = %w[address mobile_phone birth_date].freeze

  let(:convention) { create(:convention) }
  let(:profile) do
    create(
      :user_con_profile,
      convention:,
      address: "123 Main St",
      mobile_phone: "5551234",
      birth_date: Date.new(1980, 1, 2)
    )
  end

  before do
    form = create(:user_con_profile_form, convention:)
    convention.update!(user_con_profile_form: form)
    section = form.form_sections.create!(title: "Contact", position: 1)
    ["first_name", *PRIVATE_ITEMS].each_with_index do |identifier, index|
      section.form_items.create!(
        identifier:,
        item_type: "free_text",
        position: index + 1,
        properties: {
          "identifier" => identifier,
          "caption" => identifier,
          "lines" => 1
        }
      )
    end

    # Team members can have a bio, which makes their profile readable by everyone
    create(:team_member, user_con_profile: profile, event: create(:event, convention:))
  end

  def attrs_seen_by(viewer, field, arguments = "")
    query = <<~GRAPHQL
      query($id: ID!) {
        convention: conventionByRequestHost {
          user_con_profile(id: $id) { attrs: #{field}#{arguments} }
        }
      }
    GRAPHQL
    context = viewer ? {} : { convention: }
    result =
      execute_graphql_query(query, user_con_profile: viewer, context_attrs: context, variables: { id: profile.id })

    JSON.parse(result.dig("data", "convention", "user_con_profile", "attrs"))
  end

  FIELDS.each do |field|
    describe field do
      it "leaves out private answers for another attendee" do
        attrs = attrs_seen_by(create(:user_con_profile, convention:), field)

        assert_equal ["first_name"], attrs.keys
      end

      it "includes them for the person they belong to" do
        attrs = attrs_seen_by(profile, field)

        assert_equal "123 Main St", attrs["address"]
        assert_equal "5551234", attrs["mobile_phone"]
        assert_equal "1980-01-02", attrs["birth_date"]
      end

      it "includes them for a site admin" do
        attrs = attrs_seen_by(create(:user_con_profile, convention:, user: create(:site_admin)), field)

        assert_equal "123 Main St", attrs["address"]
      end
    end
  end

  it "accepts item identifiers, and filters what they select" do
    viewer = create(:user_con_profile, convention:)

    FIELDS.each do |field|
      attrs = attrs_seen_by(viewer, field, '(itemIdentifiers: ["first_name", "address"])')

      assert_equal ["first_name"], attrs.keys
    end
  end
end
