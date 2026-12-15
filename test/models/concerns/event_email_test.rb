# frozen_string_literal: true
require "test_helper"

class EventEmailTest < ActiveSupport::TestCase
  let(:convention) { create(:convention, event_mailing_list_domain: "events.example.com") }

  def team_list_errors(name)
    event = build(:event, convention:, team_mailing_list_name: name)
    event.valid?
    event.errors[:event_email]
  end

  describe "team mailing list name format" do
    it "accepts letters, numbers, hyphens, and underscores" do
      %w[biggame big-game big_game BigGame2].each { |name| assert_empty team_list_errors(name), name }
    end

    it "rejects dots, which ForwardEmail doesn't treat the way our address normalization does" do
      assert_match(/not a valid mailing list name/, team_list_errors("big.game").first)
    end

    it "rejects whitespace, including trailing whitespace" do
      assert_match(/not a valid mailing list name/, team_list_errors("biggame ").first)
      assert_match(/not a valid mailing list name/, team_list_errors("big game").first)
    end

    it "rejects a full email address typed into the name field" do
      assert_match(/not a valid mailing list name/, team_list_errors("biggame@events.example.com").first)
    end

    it "allows a blank name, which the event form sends while a team is still choosing one" do
      assert_empty team_list_errors("")
      assert_empty team_list_errors(nil)
    end

    it "doesn't complain about an unchanged legacy name when the event is saved for some other reason" do
      event = create(:event, convention:, team_mailing_list_name: "ok")
      event.update_column(:team_mailing_list_name, "legacy.name") # rubocop:disable Rails/SkipsModelValidations

      event.title = "A new title"

      assert event.valid?, event.errors.full_messages.to_sentence
    end
  end

  describe "switching away from a team mailing list" do
    let(:event) do
      create(:event, convention:, team_mailing_list_name: "biggame").tap do |event|
        create(:team_member, event:, user_con_profile: create(:user_con_profile, convention:))
      end
    end

    setup { event }

    def team_list_mappings
      EmailForwardingRouter.all_team_member_mappings.values.map(&:inbound_email)
    end

    it "starts out with the team mailing list routed" do
      assert_equal ["biggame@events.example.com"], team_list_mappings
      assert_equal "biggame", event.reload.team_mailing_list_name
    end

    it "clears the name when the client explicitly sends nil, as the event form does" do
      event.assign_form_response_attributes(
        event_email: {
          con_mail_destination: "event_email",
          email: "me@example.com",
          team_mailing_list_name: nil
        }
      )
      event.save!

      assert_nil event.reload.team_mailing_list_name
      assert_equal "me@example.com", event.email
      assert_empty team_list_mappings
    end

    it "also clears the name when the client leaves the key out entirely" do
      event.assign_form_response_attributes(
        event_email: {
          con_mail_destination: "event_email",
          email: "me@example.com"
        }
      )
      event.save!

      assert_nil event.reload.team_mailing_list_name
      assert_equal "me@example.com", event.email
      assert_empty team_list_mappings
    end

    it "clears the name when switching to team members" do
      event.assign_form_response_attributes(event_email: { con_mail_destination: "gms" })
      event.save!

      assert_nil event.reload.team_mailing_list_name
      assert_equal "gms", event.con_mail_destination
      assert_empty team_list_mappings
    end

    it "clears an invalid legacy name that is being replaced with a specified email" do
      event.update_column(:team_mailing_list_name, "legacy.name") # rubocop:disable Rails/SkipsModelValidations

      event.assign_form_response_attributes(
        event_email: {
          con_mail_destination: "event_email",
          email: "me@example.com",
          team_mailing_list_name: nil
        }
      )
      event.save!

      assert_nil event.reload.team_mailing_list_name
    end

    it "keeps using the team mailing list when a name is given, and points the email at it" do
      event.assign_form_response_attributes(event_email: { team_mailing_list_name: "newname" })
      event.save!

      event.reload
      assert_equal "newname", event.team_mailing_list_name
      assert_equal "event_email", event.con_mail_destination
      assert_equal "newname@events.example.com", event.email
    end

    it "keeps an empty-string name, which the form sends while a team is still choosing one" do
      event.assign_form_response_attributes(event_email: { team_mailing_list_name: "" })
      event.save!

      assert_equal "", event.reload.team_mailing_list_name
      assert_empty team_list_mappings
    end

    it "doesn't save a meaningless @domain address as the email while the name is blank" do
      ["", "   "].each do |blank_name|
        event.assign_form_response_attributes(event_email: { team_mailing_list_name: blank_name })
        event.save!

        event.reload
        assert_equal "event_email", event.con_mail_destination, blank_name.inspect
        assert_nil event.email, blank_name.inspect
      end
    end

    it "doesn't keep a previous contact email around as if it were the list address while the name is blank" do
      event.assign_form_response_attributes(
        event_email: {
          con_mail_destination: "event_email",
          email: "me@example.com",
          team_mailing_list_name: nil
        }
      )
      event.save!
      assert_equal "me@example.com", event.reload.email

      event.assign_form_response_attributes(event_email: { team_mailing_list_name: "" })
      event.save!

      assert_nil event.reload.email
    end
  end
end
