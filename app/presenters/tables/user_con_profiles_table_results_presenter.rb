# frozen_string_literal: true
require "money-rails/helpers/action_view_extension"

class Tables::UserConProfilesTableResultsPresenter < Tables::TableResultsPresenter
  extend MoneyRails::ActionViewExtension

  attr_reader :convention, :pundit_user

  def self.for_convention(convention, pundit_user, *)
    # UserConProfilePolicy needs these to authorize each profile.  preload, not includes, so that filtering on a joined
    # table can't turn this into one big join.
    scope = Pundit.policy_scope(pundit_user, convention.user_con_profiles).preload(:team_members, :staff_positions)
    new(convention, pundit_user, scope, *)
  end

  def self.filter_ticket_type(scope, value)
    ticket_type_ids = value.map { |id_value| id_value == "none" ? nil : id_value.to_i }

    scope.left_joins(:ticket).where(tickets: { ticket_type_id: ticket_type_ids })
  end

  def self.describe_ticket(ticket, include_payment_amount: true)
    return "Unpaid" unless ticket

    status_parts = []
    status_parts << ticket.ticket_type.name.humanize

    if include_payment_amount
      payment_amount = ticket.order_entry&.price_per_item
      status_parts << humanized_money_with_symbol(payment_amount) if payment_amount.try(:>, 0)
    end

    status_parts.compact.join(" ")
  end

  field :id, "ID"
  field :user_id, "User ID"

  field :name, "Name" do
    def apply_filter(scope, value)
      scope.name_search(value)
    end

    def sql_order(direction)
      Arel.sql(
        "lower(user_con_profiles.last_name) #{direction}, \
lower(user_con_profiles.first_name) #{direction}"
      )
    end

    def generate_csv_cell(user_con_profile)
      user_con_profile.name_inverted
    end
  end

  field :first_name, "First name" do
    def apply_filter(scope, value)
      scope.name_search(value, columns: %w[first_name])
    end

    def sql_order(direction)
      Arel.sql("lower(user_con_profiles.first_name) #{direction}")
    end
  end

  field :last_name, "Last name" do
    def apply_filter(scope, value)
      scope.name_search(value, columns: %w[last_name])
    end

    def sql_order(direction)
      Arel.sql("lower(user_con_profiles.last_name) #{direction}")
    end
  end

  field :email, "Email" do
    def apply_filter(scope, value)
      scope.joins(:user).where("lower(users.email) like :value", value: "%#{value.downcase}%")
    end

    def expand_scope_for_sort(scope, _direction)
      scope.joins(:user)
    end

    def sql_order(direction)
      Arel.sql("lower(users.email) #{direction}")
    end
  end

  field :ticket, nil do
    def csv_header
      presenter.convention.ticket_name.humanize
    end

    def apply_filter(scope, value)
      return scope unless presenter.can_read_tickets?
      Tables::UserConProfilesTableResultsPresenter.filter_ticket_type(scope, value)
    end

    def expand_scope_for_sort(scope, _direction)
      scope.left_joins(ticket: %i[ticket_type order_entry])
    end

    def sql_order(direction)
      return unless presenter.can_read_tickets?
      Arel.sql("ticket_types.name #{direction}, order_entries.price_per_item_cents #{direction}")
    end

    def generate_csv_cell(user_con_profile)
      Tables::UserConProfilesTableResultsPresenter.describe_ticket(user_con_profile.ticket)
    end
  end

  field :ticket_type, nil do
    def csv_header
      "#{presenter.convention.ticket_name.humanize} type"
    end

    def apply_filter(scope, value)
      return scope unless presenter.can_read_tickets?
      Tables::UserConProfilesTableResultsPresenter.filter_ticket_type(scope, value)
    end

    def expand_scope_for_sort(scope, _direction)
      scope.joins(ticket: :ticket_type)
    end

    def sql_order(direction)
      return unless presenter.can_read_tickets?
      Arel.sql("ticket_types.name #{direction}")
    end

    def generate_csv_cell(user_con_profile)
      Tables::UserConProfilesTableResultsPresenter.describe_ticket(
        user_con_profile.ticket,
        include_payment_amount: false
      )
    end
  end

  field :payment_amount, "Payment amount" do
    def apply_filter(scope, value)
      return scope unless presenter.can_read_tickets?
      payment_amount_fractional = (value.to_f * 100.0).to_i
      if payment_amount_fractional.zero?
        scope.left_joins(ticket: :order_entry).where(
          "order_entries.price_per_item_cents = 0 OR order_entries.price_per_item_cents IS NULL"
        )
      else
        scope.left_joins(ticket: :order_entry).where(order_entries: { price_per_item_cents: payment_amount_fractional })
      end
    end

    def generate_csv_cell(user_con_profile)
      return nil unless user_con_profile.ticket&.order_entry&.price_per_item_cents
      user_con_profile.ticket.order_entry.price_per_item_cents / 100.0
    end
  end

  field :is_team_member, "Event team member?" do
    def apply_filter(scope, value)
      if value
        scope.where(id: TeamMember.for_active_events.select(:user_con_profile_id))
      else
        scope.where.not(id: TeamMember.for_active_events.select(:user_con_profile_id))
      end
    end

    def generate_csv_cell(user_con_profile)
      user_con_profile.team_members.for_active_events.any? ? "yes" : "no"
    end
  end

  field :attending, "Attending?" do
    def apply_filter(scope, value)
      return scope unless presenter.can_read_tickets?
      value ? scope.left_joins(:ticket).where.not(tickets: { id: nil }) : scope.where.missing(:ticket)
    end

    def generate_csv_cell(user_con_profile)
      user_con_profile.ticket ? "yes" : "no"
    end
  end

  field :ticket_updated_at, nil do
    def csv_header
      "#{presenter.convention.ticket_name.humanize} status changed"
    end

    def expand_scope_for_sort(scope, _direction)
      return scope unless presenter.can_read_tickets?
      scope.joins(ticket: :ticket_type)
    end

    def sql_order(direction)
      return unless presenter.can_read_tickets?
      Arel.sql("tickets.updated_at #{direction}")
    end

    def generate_csv_cell(user_con_profile)
      user_con_profile.ticket&.updated_at&.iso8601
    end
  end

  field :privileges, "Privileges" do
    def apply_filter(scope, value)
      value.include?("site_admin") ? scope.joins(:user).where(users: { site_admin: true }) : scope
    end

    def generate_csv_cell(user_con_profile)
      user_con_profile.privileges.map(&:titleize).sort.join(", ")
    end
  end

  field :order_summary, "Order summary"

  field :form_items, "Convention-specific form items", Tables::FormItems::FormItemsField do
    def form_items_for(_user_con_profile)
      user_con_profile_form_items
    end

    def candidate_form_items
      user_con_profile_form_items
    end

    # Form items that correspond to built-in columns (e.g. first_name, email) are exported through those columns, which
    # have their own access checks
    def exposed_form_item?(form_item)
      form_item.identifier.present? && !presenter.fields.key?(form_item.identifier.to_sym)
    end

    def header_description_for(form_item)
      form_item.admin_description.presence || form_item.public_description
    end

    private

    def user_con_profile_form_items
      @user_con_profile_form_items ||= (presenter.convention.user_con_profile_form&.form_items || []).to_a
    end
  end

  def initialize(convention, pundit_user, *)
    @convention = convention
    @pundit_user = pundit_user
    super(*)
  end

  def can_read_tickets?
    return @can_read_tickets if defined?(@can_read_tickets)
    @can_read_tickets = Pundit.policy(pundit_user, Ticket.new(user_con_profile: UserConProfile.new(convention:))).read?
  end

  def csv_scope
    scoped.includes(:user, :team_members, ticket: :ticket_type, orders: { order_entries: %i[product product_variant] })
  end
end
