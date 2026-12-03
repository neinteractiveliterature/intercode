# frozen_string_literal: true
class Types::UserConProfileType < Types::BaseObject
  description <<~MARKDOWN
    A UserConProfile is a user's profile in a particular convention web site.  Most convention-level objects are
    attached to the UserConProfile (e.g. signups, event team memberships, staff positions, etc.).
  MARKDOWN

  include FormResponseAttrsFields

  # It should be safe to request these fields but they'll return nil if you're not authorized
  def self.resolve_current_pending_order(profile, context)
    # For your own profile this is the cart of the request, which combines any extra pending orders into one
    return context[:current_pending_order] if profile == context[:user_con_profile]

    # Don't use UserConProfile#current_pending_order for anyone else: looking at someone's cart shouldn't change it
    order = profile.orders.pending.order(:id).last
    order if order && Pundit.policy(context[:pundit_user], order).read?
  end

  def self.personal_info_field(field_name, *, **, &)
    resolver_name = :"resolve_personal_info_#{field_name}"
    field(field_name, *, resolve_each: resolver_name, **, &)

    define_singleton_method resolver_name do |object, context|
      return nil unless Pundit.policy(context[:pundit_user], object).read_personal_info?
      object.public_send(field_name)
    end

    define_method field_name do
      self.class.public_send(resolver_name, object, context)
    end
  end

  authorize_record

  field :ability,
        Types::AbilityType,
        resolve_batch: :batch_ability,
        null: true,
        description: "This user profile's permission set."

  field :birth_date, Types::DateType, resolve_each: true, null: true, description: "This user profile's date of birth."

  field :user,
        Types::UserType,
        association_model: UserConProfile,
        null: true,
        description: "The user account attached to this profile."

  field :bio, String, null: true, description: "The bio to display for this user profile, in Markdown format."
  field :bio_html,
        String,
        resolve_batch: :batch_bio_html,
        null: true,
        description: "The bio to display for this user profile, rendered as HTML."
  field :bio_name, String, null: true do # rubocop:disable GraphQL/ExtractType
    description "If present, overrides the name to use for this user profile in their bio display."
  end
  field :can_have_bio, Boolean, null: false, method: :can_have_bio? do
    description <<~MARKDOWN
      Is this user allowed to display a bio on the web site (e.g. because they're a convention staff member or an
      event team member)?
    MARKDOWN
  end
  field :can_override_maximum_event_provided_tickets, Boolean, resolve_each: true, null: false do # rubocop:disable GraphQL/ExtractType
    description "Does this user have permission to override the event-provided ticket thresholds in this convention?"
  end
  field :convention,
        Types::ConventionType,
        association_model: UserConProfile,
        null: false,
        description: "The convention this profile is attached to."
  field :current_pending_order, Types::OrderType, null: true, resolve_each: :resolve_current_pending_order do
    description <<~MARKDOWN
      If this profile has a pending order, returns that order. Otherwise, returns null.
    MARKDOWN
  end
  field :email, String, resolve_batch: :batch_email, null: true, description: "This user profile's email address." do
    authorize_action :read_email
  end
  field :first_name, String, null: false, description: "This user profile's first name."
  field :gravatar_enabled, Boolean, null: false, description: "Has this user enabled Gravatars for this profile?"
  field :gravatar_url,
        String,
        resolve_batch: :batch_gravatar_url,
        null: false,
        description: "The URL of this profile's Gravatar." # rubocop:disable GraphQL/ExtractType
  field :id, ID, null: false, description: "The ID of this profile."
  field :last_name, String, null: false, description: "This user profile's last name."
  field :name, String, null: false, description: "This user profile's full name, including their nickname if present."
  field :name_inverted, String, null: false, description: "This user profile's name in Last, First format."
  field :name_without_nickname, String, null: false do # rubocop:disable GraphQL/ExtractType
    description "This user profile's full name, not including their nickname."
  end
  field :needs_update, Boolean, null: false, description: "Does this profile need to be updated by the user?"
  field :nickname, String, null: true, description: "This user profile's nickname."
  field :order_summary,
        String,
        resolve_batch: :batch_order_summary,
        null: false,
        description: "A human-readable summary of all this profile's orders."
  field :orders,
        [Types::OrderType],
        resolve_batch: :batch_orders,
        null: false,
        description: "All the orders placed by this profile."
  field :ranked_choice_allow_waitlist,
        Boolean,
        resolve_each: true,
        null: false,
        deprecation_reason: "Use ranked_choice_fallback_action instead" do
    description "If this user can't be signed up for any of their ranked choices, should the site waitlist them?"
  end
  field :ranked_choice_fallback_action, Types::RankedChoiceFallbackAction, null: false do
    description "If this user can't be signed up for any of their ranked choices, what should the site do?"
  end
  field :ranked_choice_user_constraints,
        [Types::RankedChoiceUserConstraintType],
        association_model: UserConProfile,
        null: false do # rubocop:disable GraphQL/ExtractType
    description "All the constraints this profile has placed on the number of ranked choice signups they want."
  end
  field :show_nickname_in_bio, Boolean, null: true do
    description "Should this profile's bio use the nickname as part of their name?"
  end
  field :signup_constraints, Types::UserSignupConstraintsType, resolve_each: true, null: false do
    description "The current constraints on signups for this user at this convention."
  end
  field :signup_ranked_choices, [Types::SignupRankedChoiceType], association_model: UserConProfile, null: false do
    description "This user's ranked choice list for signups."
  end
  field :signup_requests, [Types::SignupRequestType], association_model: UserConProfile, null: false do # rubocop:disable GraphQL/ExtractType
    description "All the signup requests made by this profile."
  end
  field :signups, [Types::SignupType], resolve_batch: :batch_signups, null: false do
    description "All the event signups attached to this profile."
  end
  field :site_admin,
        Boolean,
        resolve_batch: :batch_site_admin,
        null: false,
        description: "Does this profile belong to a global site admin?"
  # TODO: talk to Dave about this, it will break the bios page as currently coded
  # because the page assumes Con Com is visible
  # if context[:query_from_liquid]
  #   staff_positions.select(&:visible?)
  # else
  #   staff_positions
  # end
  field :staff_positions, [Types::StaffPositionType], association_model: UserConProfile, null: false do
    description "All the staff positions this profile belongs to."
  end
  field :team_members, [Types::TeamMemberType], resolve_batch: :batch_team_members, null: false do
    description "All the team memberships this profile is in."
  end
  field :ticket, Types::TicketType, resolve_batch: :batch_ticket, null: true do
    description "This profile's convention ticket, if present."
  end
  field :user_id, ID, null: false do
    description <<~MARKDOWN
      The ID of the user account this profile belongs to.

      This is a little bit of a weird thing to expose here; normally we'd just have people query for
      User, but access to that object is restricted.  So if you need the user ID (e.g. to determine whether two profiles
      are the same person) but you don't necessarily have access to the User account, you can use this field.
    MARKDOWN
  end

  personal_info_field :accepted_clickwrap_agreement, Boolean, null: true do
    description "Has this user accepted the clickwrap agreement for this convention (if it has one)?"
  end
  personal_info_field :address, String, null: true do
    description "The street address portion of this profile's mailing address."
  end
  personal_info_field :city, String, null: true, description: "The city portion of this profile's mailing address."
  personal_info_field :country, String, null: true do
    description "The country portion of this profile's mailing address."
  end
  personal_info_field :ical_secret, String, null: true do
    description "The randomly-generated secret portion of the URL to use for fetching this profile's personal calendar."
  end
  personal_info_field :mobile_phone, String, null: true, description: "This profile's mobile phone number."
  personal_info_field :state, String, null: true, description: "The state portion of this profile's mailing address."
  personal_info_field :zipcode, String, null: true, description: "The ZIP portion of this profile's mailing address."

  batch_resolver :site_admin do |profiles, context|
    batch_users(profiles, context).map(&:site_admin?)
  end

  batch_resolver :bio_html do |profiles, context|
    keys = profiles.map { |profile| [[profile, "bio_html"], profile.bio, {}] }
    context.dataload_all(Sources::Markdown, "user_con_profile", "No bio provided", context[:controller], keys)
  end

  # Every field that returns form response values has to go through filter_private_attrs
  def self.batch_form_response_attrs_json(profiles, context, **args)
    filter_private_attrs(profiles, context, super)
  end

  def self.batch_form_response_attrs_json_with_rendered_markdown(profiles, context, **args)
    filter_private_attrs(profiles, context, super)
  end

  def self.filter_private_attrs(profiles, context, attrs_by_profile)
    profiles
      .zip(attrs_by_profile)
      .map do |profile, attrs|
        policy = policy_for(context, profile)
        allowed_attrs = attrs.keys
        allowed_attrs.delete("email") unless policy.read_email?
        allowed_attrs.delete("birth_date") unless policy.read_birth_date?
        unless policy.read_personal_info?
          allowed_attrs.select! { |attr| %w[first_name last_name nickname email birth_date].include?(attr) }
        end

        attrs.slice(*allowed_attrs)
      end
  end
  private_class_method :filter_private_attrs

  def self.batch_users(profiles, context)
    context.dataload_all(Sources::ActiveRecordAssociation, UserConProfile, :user, profiles)
  end

  batch_resolver :email do |profiles, context|
    batch_users(profiles, context).map(&:email)
  end

  # gravatar_url reads the profile's user, so that has to be loaded first
  batch_resolver :gravatar_url do |profiles, context|
    batch_users(profiles, context)
    profiles.map(&:gravatar_url)
  end

  batch_resolver :ticket do |profiles, context|
    tickets = context.dataload_all(Sources::ActiveRecordAssociation, UserConProfile, :ticket, profiles)
    tickets.map { |ticket| ticket && policy_for(context, ticket).read? ? ticket : nil }
  end

  def current_pending_order
    self.class.resolve_current_pending_order(object, context)
  end

  each_resolver :signup_constraints do |profile, _context|
    UserSignupConstraints.new(profile)
  end

  # Authorizing a signup looks at its run, event, and convention, so load those for all of them at once
  # Authorizing an order reads its tickets, and its prices are computed from its lines and coupons
  batch_resolver :orders do |profiles, context|
    orders_by_profile = context.dataload_all(Sources::ActiveRecordAssociation, UserConProfile, :orders, profiles)
    orders = orders_by_profile.flat_map(&:to_a)
    context.dataload_all(Sources::ActiveRecordAssociation, Order, :order_entries, orders)
    context.dataload_all(Sources::ActiveRecordAssociation, Order, :tickets, orders)
    applications = context.dataload_all(Sources::ActiveRecordAssociation, Order, :coupon_applications, orders)
    context.dataload_all(Sources::ActiveRecordAssociation, CouponApplication, :coupon, applications.flat_map(&:to_a))
    orders_by_profile
  end

  batch_resolver :signups do |profiles, context|
    signups_by_profile = context.dataload_all(Sources::ActiveRecordAssociation, UserConProfile, :signups, profiles)
    signups = signups_by_profile.flat_map(&:to_a)
    runs = context.dataload_all(Sources::ActiveRecordAssociation, Signup, :run, signups)
    events = context.dataload_all(Sources::ActiveRecordAssociation, Run, :event, runs)
    context.dataload_all(Sources::ActiveRecordAssociation, Event, :convention, events)
    signups_by_profile
  end

  batch_resolver :team_members do |profiles, context|
    team_members_by_profile =
      context.dataload_all(Sources::ActiveRecordAssociation, UserConProfile, :team_members, profiles)
    all_team_members = team_members_by_profile.flat_map(&:to_a)
    events = context.dataload_all(Sources::ActiveRecordAssociation, TeamMember, :event, all_team_members)
    context.dataload_all(Sources::ActiveRecordAssociation, Event, :convention, events)

    team_members_by_profile.map do |team_members|
      readable = team_members.select { |team_member| policy_for(context, team_member).read? }
      context[:query_from_liquid] ? readable.select(&:display?) : readable
    end
  end

  # The birth date takes its own permission rather than the one for the rest of the personal information
  each_resolver :birth_date do |profile, context|
    profile.birth_date if policy_for(context, profile).read_birth_date?
  end

  batch_resolver :ability do |profiles, context|
    others = profiles.reject { |profile| profile == context[:user_con_profile] }
    # AuthorizationInfo isn't a Dataloader source, so asking about anyone else's profile has always raised an error
    abilities = others.index_with { |profile| context.dataloader.with(AuthorizationInfo, UserConProfile).load(profile) }
    profiles.map { |profile| abilities.fetch(profile) { context[:pundit_user] } }
  end

  batch_resolver :order_summary do |profiles, context|
    readable = profiles.select { |profile| policy_for(context, Order.new(user_con_profile: profile)).read? }
    summaries = readable.zip(context.dataload_all(Sources::OrderSummary, readable)).to_h
    profiles.map { |profile| summaries.fetch(profile, "") }
  end

  each_resolver :can_override_maximum_event_provided_tickets do |record, context|
    user = record == context[:user_con_profile] ? context[:pundit_user] : AuthorizationInfo.new(record.user, nil)

    override = context[:convention].ticket_types.new.maximum_event_provided_tickets_overrides.new
    Pundit.policy(user, override).create?
  end

  each_resolver :ranked_choice_allow_waitlist do |record, _context|
    record.ranked_choice_fallback_action == "waitlist"
  end

  # Loads what #form needs for several profiles at once
  def self.preload_forms(profiles, context)
    conventions = context.dataload_all(Sources::ActiveRecordAssociation, UserConProfile, :convention, profiles)
    context.dataload_all(Sources::ActiveRecordAssociation, Convention, :user_con_profile_form, conventions)
  end
end
# rubocop:enable Metrics/ClassLength
