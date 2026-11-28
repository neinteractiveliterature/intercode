# frozen_string_literal: true
#
class Types::AbilityType < Types::BaseObject
  description "Describes what actions the current user is permitted to perform."

  field :can_become_user_con_profile, Boolean, resolve_static: true, null: false do
    argument :user_con_profile_id, ID, required: false, camelize: true
  end
  field :can_create_cms_content_groups, Boolean, resolve_static: true, null: false
  field :can_create_cms_files, Boolean, resolve_static: true, null: false
  field :can_create_cms_graphql_queries, Boolean, resolve_static: true, null: false
  field :can_create_cms_layouts, Boolean, resolve_static: true, null: false
  field :can_create_cms_navigation_items, Boolean, resolve_static: true, null: false
  field :can_create_cms_partials, Boolean, resolve_static: true, null: false
  field :can_create_cms_variables, Boolean, resolve_static: true, null: false
  field :can_create_orders, Boolean, resolve_static: true, null: false
  field :can_create_pages, Boolean, resolve_static: true, null: false
  field :can_create_tickets, Boolean, resolve_static: true, null: false
  field :can_create_user_con_profiles, Boolean, resolve_static: true, null: false
  field :can_delete_event,
        Boolean,
        resolve_static: true,
        null: false,
        deprecation_reason: "Deleting events is never allowed; this always returns false" do
    argument :event_id, ID, required: false, camelize: true
  end
  field :can_delete_event_proposal, Boolean, resolve_static: true, null: false do
    argument :event_proposal_id, ID, required: false, camelize: true
  end
  field :can_delete_ticket, Boolean, resolve_static: true, null: false do
    argument :ticket_id, ID, required: false, camelize: true
  end
  field :can_delete_user_con_profile, Boolean, resolve_static: true, null: false do
    argument :user_con_profile_id, ID, required: false, camelize: true
  end
  field :can_force_confirm_signup, Boolean, resolve_static: true, null: false do
    argument :signup_id, ID, required: false, camelize: true
  end
  field :can_list_events, Boolean, resolve_static: true, null: false
  field :can_manage_any_cms_content, Boolean, resolve_static: true, null: false
  field :can_manage_conventions, Boolean, resolve_static: true, null: false
  field :can_manage_email_routes, Boolean, resolve_static: true, null: false
  field :can_manage_forms, Boolean, resolve_static: true, null: false
  field :can_manage_oauth_applications, Boolean, resolve_static: true, null: false
  field :can_manage_rooms, Boolean, resolve_static: true, null: false
  field :can_manage_runs, Boolean, resolve_static: true, null: false
  field :can_manage_signups, Boolean, resolve_static: true, null: false
  field :can_manage_staff_positions, Boolean, resolve_static: true, null: false
  field :can_manage_ticket_types, Boolean, resolve_static: true, null: false
  field :can_override_maximum_event_provided_tickets, Boolean, resolve_static: true, null: false
  field :can_read_admin_notes_on_event_proposal, Boolean, resolve_static: true, null: false do
    argument :event_proposal_id, ID, required: false, camelize: true
  end
  field :can_read_any_mailing_list, Boolean, resolve_static: true, null: false
  field :can_read_event_proposals, Boolean, resolve_static: true, null: false
  field :can_read_event_signups, Boolean, resolve_static: true, null: false do
    argument :event_id, ID, required: false, camelize: true
  end
  field :can_read_orders, Boolean, resolve_static: true, null: false
  field :can_read_organizations, Boolean, resolve_static: true, null: false
  field :can_read_reports, Boolean, resolve_static: true, null: false
  field :can_read_schedule, Boolean, resolve_static: true, null: false
  field :can_read_schedule_with_counts, Boolean, resolve_static: true, null: false
  field :can_read_signups, Boolean, resolve_static: true, null: false
  field :can_read_tickets, Boolean, resolve_static: true, null: false
  field :can_read_user_activity_alerts, Boolean, resolve_static: true, null: false
  field :can_read_user_con_profiles, Boolean, resolve_static: true, null: false
  field :can_read_users, Boolean, resolve_static: true, null: false
  field :can_update_admin_notes_on_event_proposal, Boolean, resolve_static: true, null: false do
    argument :event_proposal_id, ID, required: false, camelize: true
  end
  field :can_update_bucket_signup, Boolean, resolve_static: true, null: false do
    argument :signup_id, ID, required: false, camelize: true
  end
  field :can_update_convention, Boolean, resolve_static: true, null: false
  field :can_update_counted_signup, Boolean, resolve_static: true, null: false do
    argument :signup_id, ID, required: false, camelize: true
  end
  field :can_update_departments, Boolean, resolve_static: true, null: false
  field :can_update_event, Boolean, resolve_static: true, null: false do
    argument :event_id, ID, required: false, camelize: true
  end
  field :can_update_event_categories, Boolean, resolve_static: true, null: false
  field :can_update_event_proposal, Boolean, resolve_static: true, null: false do
    argument :event_proposal_id, ID, required: false, camelize: true
  end
  field :can_update_notification_templates, Boolean, resolve_static: true, null: false
  field :can_update_orders, Boolean, resolve_static: true, null: false
  field :can_update_products, Boolean, resolve_static: true, null: false
  field :can_update_signup, Boolean, resolve_static: true, null: false do
    argument :signup_id, ID, required: false, camelize: true
  end
  field :can_update_signups, Boolean, resolve_static: true, null: false
  field :can_update_ticket, Boolean, resolve_static: true, null: false do
    argument :ticket_id, ID, required: false, camelize: true
  end
  field :can_update_user_con_profile, Boolean, resolve_static: true, null: false do
    argument :user_con_profile_id, ID, required: false, camelize: true
  end
  field :can_withdraw_all_user_con_profile_signups, Boolean, resolve_static: true, null: false do
    argument :user_con_profile_id, ID, required: false, camelize: true
  end

  static_resolver :can_create_pages do |context|
    policy_for(context, Page.new(parent: context[:convention])).create?
  end
  static_resolver :can_create_cms_partials do |context|
    policy_for(context, CmsPartial.new(parent: context[:convention])).create?
  end
  static_resolver :can_create_cms_files do |context|
    policy_for(context, CmsFile.new(parent: context[:convention])).create?
  end
  static_resolver :can_create_cms_layouts do |context|
    policy_for(context, CmsLayout.new(parent: context[:convention])).create?
  end
  static_resolver :can_create_cms_navigation_items do |context|
    policy_for(context, CmsNavigationItem.new(parent: context[:convention])).create?
  end
  static_resolver :can_create_cms_variables do |context|
    policy_for(context, CmsVariable.new(parent: context[:convention])).create?
  end
  static_resolver :can_create_cms_graphql_queries do |context|
    policy_for(context, CmsGraphqlQuery.new(parent: context[:convention])).create?
  end
  static_resolver :can_create_cms_content_groups do |context|
    policy_for(context, CmsContentGroup.new(parent: context[:convention])).create?
  end
  static_resolver :can_manage_any_cms_content do |context|
    PagePolicy::ManageScope.new(context[:pundit_user], (context[:convention] || RootSite.instance).pages).resolve.any?
  end
  static_resolver :can_manage_conventions do |context|
    policy_for(context, Convention.new).manage?
  end
  static_resolver :can_update_convention do |context|
    !!(context[:convention] && policy_for(context, context[:convention]).update?)
  end
  static_resolver :can_manage_email_routes do |context|
    policy_for(context, EmailRoute.new).manage?
  end

  static_resolver :can_override_maximum_event_provided_tickets do |context|
    override = MaximumEventProvidedTicketsOverride.new(event: Event.new(convention: context[:convention]))
    policy_for(context, override).create?
  end

  static_resolver :can_update_signup do |context, **args|
    context.dataloader.with(Sources::ModelPermission, Signup).load([context[:pundit_user], :update, args[:signup_id]])
  end

  static_resolver :can_update_counted_signup do |context, **args|
    context
      .dataloader
      .with(Sources::ModelPermission, Signup)
      .load([context[:pundit_user], :update_counted, args[:signup_id]])
  end

  static_resolver :can_force_confirm_signup do |context, **args|
    context
      .dataloader
      .with(Sources::ModelPermission, Signup)
      .load([context[:pundit_user], :force_confirm, args[:signup_id]])
  end

  static_resolver :can_update_bucket_signup do |context, **args|
    context
      .dataloader
      .with(Sources::ModelPermission, Signup)
      .load([context[:pundit_user], :update_bucket, args[:signup_id]])
  end

  static_resolver :can_update_event_categories do |context|
    !!(context[:convention] && policy_for(context, EventCategory.new(convention: context[:convention])).update?)
  end

  static_resolver :can_update_event do |context, **args|
    context.dataloader.with(Sources::ModelPermission, Event).load([context[:pundit_user], :update, args[:event_id]])
  end

  static_resolver :can_delete_event do |context, **args|
    context.dataloader.with(Sources::ModelPermission, Event).load([context[:pundit_user], :destroy, args[:event_id]])
  end

  static_resolver :can_read_orders do |context|
    !!(
      context[:convention] &&
        policy_for(context, Order.new(user_con_profile: UserConProfile.new(convention: context[:convention]))).read?
    )
  end

  static_resolver :can_create_orders do |context|
    !!(
      context[:convention] &&
        policy_for(context, Order.new(user_con_profile: UserConProfile.new(convention: context[:convention]))).create?
    )
  end

  static_resolver :can_read_schedule do |context|
    !!(context[:convention] && policy_for(context, context[:convention]).schedule?)
  end

  static_resolver :can_read_schedule_with_counts do |context|
    !!(context[:convention] && policy_for(context, context[:convention]).schedule_with_counts?)
  end

  static_resolver :can_list_events do |context|
    !!(context[:convention] && policy_for(context, context[:convention]).list_events?)
  end

  static_resolver :can_read_event_proposals do |context|
    !!(context[:convention] && policy_for(context, context[:convention]).view_event_proposals?)
  end

  static_resolver :can_read_any_mailing_list do |context|
    !!(
      context[:convention] &&
        policy_for(context, MailingListsPresenter.new(context[:convention])).read_any_mailing_list?
    )
  end

  static_resolver :can_read_reports do |context|
    !!(context[:convention] && policy_for(context, context[:convention]).view_reports?)
  end

  static_resolver :can_read_tickets do |context|
    !!(
      context[:convention] &&
        policy_for(context, Ticket.new(user_con_profile: UserConProfile.new(convention: context[:convention]))).read?
    )
  end

  static_resolver :can_manage_forms do |context|
    !!(context[:convention] && policy_for(context, Form.new(convention: context[:convention])).manage?)
  end

  static_resolver :can_manage_oauth_applications do |context|
    policy_for(context, Doorkeeper.config.application_model.new).manage?
  end

  static_resolver :can_manage_runs do |context|
    !!(context[:convention] && policy_for(context, Run.new(event: Event.new(convention: context[:convention]))).manage?)
  end

  static_resolver :can_manage_rooms do |context|
    !!(context[:convention] && policy_for(context, Room.new(convention: context[:convention])).manage?)
  end

  static_resolver :can_manage_signups do |context|
    !!(
      context[:convention] &&
        policy_for(context, Signup.new(run: Run.new(event: Event.new(convention: context[:convention])))).manage?
    )
  end

  static_resolver :can_manage_staff_positions do |context|
    !!(context[:convention] && policy_for(context, StaffPosition.new(convention: context[:convention])).manage?)
  end

  static_resolver :can_manage_ticket_types do |context|
    !!(context[:convention] && policy_for(context, ::TicketType.new(convention: context[:convention])).manage?)
  end

  static_resolver :can_read_admin_notes_on_event_proposal do |context, **args|
    context
      .dataloader
      .with(Sources::ModelPermission, EventProposal)
      .load([context[:pundit_user], :read_admin_notes, args[:event_proposal_id]])
  end

  static_resolver :can_update_admin_notes_on_event_proposal do |context, **args|
    context
      .dataloader
      .with(Sources::ModelPermission, EventProposal)
      .load([context[:pundit_user], :update_admin_notes, args[:event_proposal_id]])
  end

  static_resolver :can_update_event_proposal do |context, **args|
    context
      .dataloader
      .with(Sources::ModelPermission, EventProposal)
      .load([context[:pundit_user], :update, args[:event_proposal_id]])
  end

  static_resolver :can_delete_event_proposal do |context, **args|
    context
      .dataloader
      .with(Sources::ModelPermission, EventProposal)
      .load([context[:pundit_user], :destroy, args[:event_proposal_id]])
  end

  static_resolver :can_update_orders do |context|
    policy_for(context, Order.new(user_con_profile: UserConProfile.new(convention: context[:convention]))).update?
  end

  static_resolver :can_create_tickets do |context|
    policy_for(context, Ticket.new(user_con_profile: UserConProfile.new(convention: context[:convention]))).create?
  end

  static_resolver :can_update_ticket do |context, **args|
    context.dataloader.with(Sources::ModelPermission, Ticket).load([context[:pundit_user], :update, args[:ticket_id]])
  end

  static_resolver :can_delete_ticket do |context, **args|
    context.dataloader.with(Sources::ModelPermission, Ticket).load([context[:pundit_user], :destroy, args[:ticket_id]])
  end

  static_resolver :can_read_organizations do |context|
    policy_for(context, Organization.new).read?
  end

  static_resolver :can_read_signups do |context|
    policy_for(context, Signup.new(run: Run.new(event: Event.new(convention: context[:convention])))).read?
  end

  static_resolver :can_read_event_signups do |context, **args|
    event = context[:convention].events.find(args[:event_id])
    policy_for(context, Signup.new(run: Run.new(event:))).read?
  end

  static_resolver :can_read_user_activity_alerts do |context|
    !!(context[:convention] && policy_for(context, UserActivityAlert.new(convention: context[:convention])).read?)
  end

  static_resolver :can_read_users do |context|
    policy_for(context, User.new).read?
  end

  static_resolver :can_update_departments do |context|
    policy_for(context, Department.new(convention: context[:convention])).update?
  end

  static_resolver :can_update_notification_templates do |context|
    policy_for(context, NotificationTemplate.new(convention: context[:convention])).update?
  end

  static_resolver :can_update_signups do |context|
    policy_for(context, Signup.new(run: Run.new(event: Event.new(convention: context[:convention])))).update?
  end

  static_resolver :can_update_products do |context|
    policy_for(context, Product.new(convention: context[:convention])).update?
  end

  static_resolver :can_read_user_con_profiles do |context|
    !!(context[:convention] && policy_for(context, context[:convention]).view_attendees?)
  end

  static_resolver :can_create_user_con_profiles do |context|
    policy_for(context, UserConProfile.new(convention: context[:convention])).create?
  end

  static_resolver :can_update_user_con_profile do |context, **args|
    context
      .dataloader
      .with(Sources::ModelPermission, UserConProfile)
      .load([context[:pundit_user], :update, args[:user_con_profile_id]])
  end

  static_resolver :can_delete_user_con_profile do |context, **args|
    context
      .dataloader
      .with(Sources::ModelPermission, UserConProfile)
      .load([context[:pundit_user], :destroy, args[:user_con_profile_id]])
  end

  static_resolver :can_become_user_con_profile do |context, **args|
    context
      .dataloader
      .with(Sources::ModelPermission, UserConProfile)
      .load([context[:pundit_user], :become, args[:user_con_profile_id]])
  end

  static_resolver :can_withdraw_all_user_con_profile_signups do |context, **args|
    context
      .dataloader
      .with(Sources::ModelPermission, UserConProfile)
      .load([context[:pundit_user], :withdraw_all_signups, args[:user_con_profile_id]])
  end
end
