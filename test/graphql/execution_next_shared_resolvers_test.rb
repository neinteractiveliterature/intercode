# frozen_string_literal: true
require "test_helper"

# Fields converted along with the schedule grid's because they share code with them, but which the grid doesn't query
class ExecutionNextSharedResolversTest < ActiveSupport::TestCase
  include ExecutionEngineComparisonHelper

  let(:convention) { create(:convention) }
  let(:admin) { create(:user_con_profile, convention:, user: create(:site_admin)) }

  def contact_identifiers
    %w[first_name address]
  end

  def admin_context
    -> { ActiveSupport::TestCase::TestGraphqlContext.with_user_con_profile(UserConProfile.find(admin.id)) }
  end

  # signup_count_by_state_and_bucket_key_and_counted isn't here: it's deprecated, and raises on both engines because
  # SignupCountPresenter no longer has the method it calls
  it "resolves every signup count field on runs" do
    event = create(:event, convention:)
    runs = create_list(:run, 3, event:)
    runs.each { |run| create(:signup, run:, user_con_profile: create(:user_con_profile, convention:)) }

    data =
      assert_engines_agree(
        [Types::RunType],
        "confirmed_signup_count confirmed_limited_signup_count waitlisted_signup_count not_counted_signup_count " \
          "not_counted_confirmed_signup_count " \
          "grouped_signup_counts { bucket_key requested_bucket { id } requested_bucket_key count state }",
        -> { Run.where(id: runs.map(&:id)).order(:id).to_a },
        admin_context
      )

    assert_equal [1, 1, 1], data.pluck("confirmed_signup_count")
  end

  %w[form_response_attrs_json form_response_attrs_json_with_rendered_markdown].each do |field|
    it "resolves #{field} for several profiles" do
      convention.update!(user_con_profile_form: create(:user_con_profile_form, convention:))
      profiles = create_list(:user_con_profile, 3, convention:)

      data =
        assert_engines_agree(
          [Types::UserConProfileType],
          "#{field} current_user_form_item_viewer_role current_user_form_item_writer_role",
          -> { UserConProfile.where(id: profiles.map(&:id)).order(:id).to_a },
          admin_context
        )

      assert_equal 3, data.size
    end

    it "resolves #{field} for several event proposals" do
      event_category = create(:event_category, convention:)
      proposals = create_list(:event_proposal, 3, convention:, event_category:)

      data =
        assert_engines_agree(
          [Types::EventProposalType],
          "#{field} current_user_form_item_viewer_role",
          -> { EventProposal.where(id: proposals.map(&:id)).order(:id).to_a },
          admin_context
        )

      assert_equal 3, data.size
    end

    # UserConProfileType overrides both fields to filter them, which the batch resolvers have to go through
    it "leaves private answers out of #{field} for another attendee" do
      form = create(:user_con_profile_form, convention:)
      convention.update!(user_con_profile_form: form)
      section = form.form_sections.create!(title: "Contact", position: 1)
      contact_identifiers.each_with_index do |identifier, index|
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
      subject_profile = create(:user_con_profile, convention:, address: "123 Main St")
      # Team members can have a bio, which makes their profile readable by everyone
      create(:team_member, user_con_profile: subject_profile, event: create(:event, convention:))
      viewer = create(:user_con_profile, convention:)

      data =
        assert_engines_agree(
          Types::UserConProfileType,
          field,
          -> { UserConProfile.find(subject_profile.id) },
          -> { ActiveSupport::TestCase::TestGraphqlContext.with_user_con_profile(UserConProfile.find(viewer.id)) }
        )

      assert_equal ["first_name"], JSON.parse(data[field]).keys
    end
  end
end
