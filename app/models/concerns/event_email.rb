# frozen_string_literal: true
require "mail"

module EventEmail
  extend ActiveSupport::Concern

  # Characters that are safe in the local part of a team mailing list address.  In particular no dots (our address
  # normalization strips them, but ForwardEmail doesn't, so they break routing) and no whitespace.
  TEAM_MAILING_LIST_NAME_FORMAT = /\A[A-Za-z0-9_-]+\z/

  included do
    validate :team_mailing_list_name_must_be_valid_format, if: :team_mailing_list_name_changed?
    validate :team_mailing_list_name_must_not_be_taken
    validate :team_mailing_list_name_must_not_be_reserved
  end

  def event_email
    {
      con_mail_destination: read_form_response_attribute(:con_mail_destination),
      email: read_form_response_attribute(:email),
      team_mailing_list_name: read_form_response_attribute(:team_mailing_list_name)
    }
  end

  def event_email=(attributes)
    symbolized_attributes = attributes.symbolize_keys
    if symbolized_attributes[:team_mailing_list_name]
      assign_form_response_attributes(team_mailing_list_name: symbolized_attributes[:team_mailing_list_name])
      assign_form_response_attributes(con_mail_destination: "event_email", email: team_mailing_list_email)
    else
      # No team mailing list name (or an explicit nil/false), so the team isn't using a mailing list any more.  Clear
      # any previously-saved name even if the client left the key out entirely (JSON.stringify drops undefined keys);
      # otherwise the stale name would stay in the database and its alias would keep being synced to ForwardEmail.
      assign_form_response_attributes(symbolized_attributes.reverse_merge(team_mailing_list_name: nil))
    end
    event_email
  end

  # nil while the team hasn't chosen a name yet (the event form sends an empty string for that), rather than a
  # meaningless address like "@events.example.com"
  def team_mailing_list_email
    name = read_form_response_attribute(:team_mailing_list_name)
    return nil if name.blank?

    "#{name}@" + convention.event_mailing_list_domain.to_s
  end

  def reserved_team_mailing_list_names
    convention.staff_positions.filter_map do |staff_position|
      next unless staff_position.email
      address = Mail::Address.new(staff_position.email)
      address.local
    end
  end

  # A blank name is allowed here, since the event form sends an empty string while a team is still choosing a name.
  # Blank names are left out of email routing entirely.
  def team_mailing_list_name_must_be_valid_format
    return if team_mailing_list_name.blank?
    return if TEAM_MAILING_LIST_NAME_FORMAT.match?(team_mailing_list_name)

    errors.add :event_email,
               "#{team_mailing_list_name.inspect} is not a valid mailing list name.  Names can only contain letters, \
numbers, hyphens, and underscores (no dots or spaces)."
  end

  def team_mailing_list_name_must_not_be_reserved
    return if team_mailing_list_name.blank?
    return unless reserved_team_mailing_list_names.include?(team_mailing_list_name)

    errors.add :event_email,
               "#{team_mailing_list_email} is a reserved email address \
and cannot be used for an event team"
  end

  def team_mailing_list_name_must_not_be_taken
    return if team_mailing_list_name.blank?

    [Event, EventProposal].each do |model_class|
      scope =
        other_models_for_team_mailing_list_conflicts(model_class).where(team_mailing_list_name: team_mailing_list_name)
      next unless scope.any?

      errors.add :event_email,
                 "#{team_mailing_list_email} is already in use by another \
event (#{scope.map(&:title).to_sentence})"
      break
    end
  end

  def other_models_for_team_mailing_list_conflicts(model_class)
    scope = model_class.where(convention_id: convention_id)
    scope = scope.where.not(id: id) if persisted? && is_a?(model_class)

    scope
  end
end
