/* eslint-disable */
export type Maybe<T> = T | null;
export type InputMaybe<T> = Maybe<T>;
/** All built-in and custom scalars, mapped to their actual values */
export type Scalars = {
  ID: { input: string; output: string; }
  String: { input: string; output: string; }
  Boolean: { input: boolean; output: boolean; }
  Int: { input: number; output: number; }
  Float: { input: number; output: number; }
  BigDecimal: { input: string; output: string; }
  /** Date in ISO8601 format */
  Date: { input: string; output: string; }
  /** Represents untyped JSON */
  JSON: { input: unknown; output: unknown; }
  /** An arbitrary object, serialized as JSON */
  Json: { input: string; output: string; }
  Upload: { input: File; output: File; }
};

/** Describes what actions the current user is permitted to perform. */
export type Ability = {
  __typename: 'Ability';
  can_become_user_con_profile: Scalars['Boolean']['output'];
  can_create_cms_content_groups: Scalars['Boolean']['output'];
  can_create_cms_files: Scalars['Boolean']['output'];
  can_create_cms_graphql_queries: Scalars['Boolean']['output'];
  can_create_cms_layouts: Scalars['Boolean']['output'];
  can_create_cms_navigation_items: Scalars['Boolean']['output'];
  can_create_cms_partials: Scalars['Boolean']['output'];
  can_create_cms_variables: Scalars['Boolean']['output'];
  can_create_orders: Scalars['Boolean']['output'];
  can_create_pages: Scalars['Boolean']['output'];
  can_create_tickets: Scalars['Boolean']['output'];
  can_create_user_con_profiles: Scalars['Boolean']['output'];
  /** @deprecated Deleting events is never allowed; this always returns false */
  can_delete_event: Scalars['Boolean']['output'];
  can_delete_event_proposal: Scalars['Boolean']['output'];
  can_delete_ticket: Scalars['Boolean']['output'];
  can_delete_user_con_profile: Scalars['Boolean']['output'];
  can_force_confirm_signup: Scalars['Boolean']['output'];
  can_list_events: Scalars['Boolean']['output'];
  can_manage_any_cms_content: Scalars['Boolean']['output'];
  can_manage_conventions: Scalars['Boolean']['output'];
  can_manage_email_routes: Scalars['Boolean']['output'];
  can_manage_forms: Scalars['Boolean']['output'];
  can_manage_oauth_applications: Scalars['Boolean']['output'];
  can_manage_rooms: Scalars['Boolean']['output'];
  can_manage_runs: Scalars['Boolean']['output'];
  can_manage_signups: Scalars['Boolean']['output'];
  can_manage_staff_positions: Scalars['Boolean']['output'];
  can_manage_ticket_types: Scalars['Boolean']['output'];
  can_override_maximum_event_provided_tickets: Scalars['Boolean']['output'];
  can_read_admin_notes_on_event_proposal: Scalars['Boolean']['output'];
  can_read_any_mailing_list: Scalars['Boolean']['output'];
  can_read_event_proposals: Scalars['Boolean']['output'];
  can_read_event_signups: Scalars['Boolean']['output'];
  can_read_orders: Scalars['Boolean']['output'];
  can_read_organizations: Scalars['Boolean']['output'];
  can_read_reports: Scalars['Boolean']['output'];
  can_read_schedule: Scalars['Boolean']['output'];
  can_read_schedule_with_counts: Scalars['Boolean']['output'];
  can_read_signups: Scalars['Boolean']['output'];
  can_read_tickets: Scalars['Boolean']['output'];
  can_read_user_activity_alerts: Scalars['Boolean']['output'];
  can_read_user_con_profiles: Scalars['Boolean']['output'];
  can_read_users: Scalars['Boolean']['output'];
  can_update_admin_notes_on_event_proposal: Scalars['Boolean']['output'];
  can_update_bucket_signup: Scalars['Boolean']['output'];
  can_update_convention: Scalars['Boolean']['output'];
  can_update_counted_signup: Scalars['Boolean']['output'];
  can_update_departments: Scalars['Boolean']['output'];
  can_update_event: Scalars['Boolean']['output'];
  can_update_event_categories: Scalars['Boolean']['output'];
  can_update_event_proposal: Scalars['Boolean']['output'];
  can_update_notification_templates: Scalars['Boolean']['output'];
  can_update_orders: Scalars['Boolean']['output'];
  can_update_products: Scalars['Boolean']['output'];
  can_update_signup: Scalars['Boolean']['output'];
  can_update_signups: Scalars['Boolean']['output'];
  can_update_ticket: Scalars['Boolean']['output'];
  can_update_user_con_profile: Scalars['Boolean']['output'];
  can_withdraw_all_user_con_profile_signups: Scalars['Boolean']['output'];
};


/** Describes what actions the current user is permitted to perform. */
export type AbilityCan_Become_User_Con_ProfileArgs = {
  userConProfileId?: InputMaybe<Scalars['ID']['input']>;
};


/** Describes what actions the current user is permitted to perform. */
export type AbilityCan_Delete_EventArgs = {
  eventId?: InputMaybe<Scalars['ID']['input']>;
};


/** Describes what actions the current user is permitted to perform. */
export type AbilityCan_Delete_Event_ProposalArgs = {
  eventProposalId?: InputMaybe<Scalars['ID']['input']>;
};


/** Describes what actions the current user is permitted to perform. */
export type AbilityCan_Delete_TicketArgs = {
  ticketId?: InputMaybe<Scalars['ID']['input']>;
};


/** Describes what actions the current user is permitted to perform. */
export type AbilityCan_Delete_User_Con_ProfileArgs = {
  userConProfileId?: InputMaybe<Scalars['ID']['input']>;
};


/** Describes what actions the current user is permitted to perform. */
export type AbilityCan_Force_Confirm_SignupArgs = {
  signupId?: InputMaybe<Scalars['ID']['input']>;
};


/** Describes what actions the current user is permitted to perform. */
export type AbilityCan_Read_Admin_Notes_On_Event_ProposalArgs = {
  eventProposalId?: InputMaybe<Scalars['ID']['input']>;
};


/** Describes what actions the current user is permitted to perform. */
export type AbilityCan_Read_Event_SignupsArgs = {
  eventId?: InputMaybe<Scalars['ID']['input']>;
};


/** Describes what actions the current user is permitted to perform. */
export type AbilityCan_Update_Admin_Notes_On_Event_ProposalArgs = {
  eventProposalId?: InputMaybe<Scalars['ID']['input']>;
};


/** Describes what actions the current user is permitted to perform. */
export type AbilityCan_Update_Bucket_SignupArgs = {
  signupId?: InputMaybe<Scalars['ID']['input']>;
};


/** Describes what actions the current user is permitted to perform. */
export type AbilityCan_Update_Counted_SignupArgs = {
  signupId?: InputMaybe<Scalars['ID']['input']>;
};


/** Describes what actions the current user is permitted to perform. */
export type AbilityCan_Update_EventArgs = {
  eventId?: InputMaybe<Scalars['ID']['input']>;
};


/** Describes what actions the current user is permitted to perform. */
export type AbilityCan_Update_Event_ProposalArgs = {
  eventProposalId?: InputMaybe<Scalars['ID']['input']>;
};


/** Describes what actions the current user is permitted to perform. */
export type AbilityCan_Update_SignupArgs = {
  signupId?: InputMaybe<Scalars['ID']['input']>;
};


/** Describes what actions the current user is permitted to perform. */
export type AbilityCan_Update_TicketArgs = {
  ticketId?: InputMaybe<Scalars['ID']['input']>;
};


/** Describes what actions the current user is permitted to perform. */
export type AbilityCan_Update_User_Con_ProfileArgs = {
  userConProfileId?: InputMaybe<Scalars['ID']['input']>;
};


/** Describes what actions the current user is permitted to perform. */
export type AbilityCan_Withdraw_All_User_Con_Profile_SignupsArgs = {
  userConProfileId?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated input type of AcceptClickwrapAgreement */
export type AcceptClickwrapAgreementInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
};

/** Autogenerated return type of AcceptClickwrapAgreement. */
export type AcceptClickwrapAgreementPayload = {
  __typename: 'AcceptClickwrapAgreementPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The current user's profile. */
  my_profile: UserConProfile;
};

/** Autogenerated input type of AcceptSignupRequest */
export type AcceptSignupRequestInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the signup request to accept. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of AcceptSignupRequest. */
export type AcceptSignupRequestPayload = {
  __typename: 'AcceptSignupRequestPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The signup that was accepted. */
  signup: Signup;
  /** The signup request that was accepted. */
  signup_request: SignupRequest;
};

/** An uploaded file */
export type ActiveStorageAttachment = {
  __typename: 'ActiveStorageAttachment';
  /** The size of the file in bytes */
  byte_size: Scalars['Int']['output'];
  /** The MIME type of the file */
  content_type: Scalars['String']['output'];
  /** The name the file was uploaded with */
  filename: Scalars['String']['output'];
  /** The ID of this file */
  id: Scalars['ID']['output'];
  /** A URL for a copy of this image no larger than the given size */
  resized_url?: Maybe<Scalars['String']['output']>;
  /** A URL for downloading the file */
  url: Scalars['String']['output'];
};


/** An uploaded file */
export type ActiveStorageAttachmentResized_UrlArgs = {
  maxHeight: Scalars['Int']['input'];
  maxWidth: Scalars['Int']['input'];
};

/** Autogenerated input type of AddOrderEntryToCurrentPendingOrder */
export type AddOrderEntryToCurrentPendingOrderInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The order entry to add. */
  order_entry: OrderEntryInput;
  /** The amount to charge, if this is a pay-what-you-want product. */
  pay_what_you_want_amount?: InputMaybe<MoneyInput>;
};

/** Autogenerated return type of AddOrderEntryToCurrentPendingOrder. */
export type AddOrderEntryToCurrentPendingOrderPayload = {
  __typename: 'AddOrderEntryToCurrentPendingOrderPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The order entry that was added or updated. */
  order_entry: OrderEntry;
};

/** Autogenerated input type of AttachImageToEvent */
export type AttachImageToEventInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the image to event to attach. */
  id?: InputMaybe<Scalars['ID']['input']>;
  /** The signed ID of the uploaded file. */
  signedBlobId: Scalars['ID']['input'];
};

/** Autogenerated return type of AttachImageToEvent. */
export type AttachImageToEventPayload = {
  __typename: 'AttachImageToEventPayload';
  /** The attached image. */
  attachment: ActiveStorageAttachment;
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The event that was attached. */
  event: Event;
};

/** Autogenerated input type of AttachImageToEventProposal */
export type AttachImageToEventProposalInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the image to event proposal to attach. */
  id?: InputMaybe<Scalars['ID']['input']>;
  /** The signed ID of the uploaded file. */
  signedBlobId: Scalars['ID']['input'];
};

/** Autogenerated return type of AttachImageToEventProposal. */
export type AttachImageToEventProposalPayload = {
  __typename: 'AttachImageToEventProposalPayload';
  /** The attached image. */
  attachment: ActiveStorageAttachment;
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The event proposal that was attached. */
  event_proposal: EventProposal;
};

/** An OAuth application that a user has authorized. */
export type AuthorizedApplication = {
  __typename: 'AuthorizedApplication';
  /** Whether this is the built-in Intercode frontend application. */
  is_intercode_frontend: Scalars['Boolean']['output'];
  /** The display name of the OAuth application. */
  name: Scalars['String']['output'];
  /** The OAuth scopes granted to this application. */
  scopes: Array<Scalars['String']['output']>;
  /** The OAuth application's unique identifier. */
  uid: Scalars['ID']['output'];
};

/** A mapping from an old bucket to a new bucket when changing a registration policy */
export type BucketKeyMappingInput = {
  /** The id of the old bucket being removed or changed */
  fromBucketId?: InputMaybe<Scalars['ID']['input']>;
  /**
   * The id of the new bucket to map to (nil means no preference). Only usable when mapping
   * to a bucket that already exists -- mapping to a bucket being newly created in the same
   * edit still requires to_key, since it has no id yet.
   */
  toBucketId?: InputMaybe<Scalars['ID']['input']>;
  /**
   * The new bucket key to map to (nil means no preference)
   * @deprecated Use to_bucket_id instead
   */
  to_key?: InputMaybe<Scalars['String']['input']>;
};

/** Autogenerated input type of CancelOrder */
export type CancelOrderInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the cancel order to use. */
  id?: InputMaybe<Scalars['ID']['input']>;
  /** If true, don't refund any payment for this. */
  skip_refund?: InputMaybe<Scalars['Boolean']['input']>;
};

/** Autogenerated return type of CancelOrder. */
export type CancelOrderPayload = {
  __typename: 'CancelOrderPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The order that this mutation affected. */
  order: Order;
};

/** How many signups of a state were a person's nth choice */
export type ChoiceCount = {
  __typename: 'ChoiceCount';
  /** Which choice this was, counting from 1 */
  choice: Scalars['Int']['output'];
  /** The number of signups */
  count: Scalars['Int']['output'];
  /** The state of the signups */
  state: SignupState;
};

export type CmsContent = CmsLayout | CmsPartial | Page;

/** A named set of CMS content, used to grant permissions on all of it at once */
export type CmsContentGroup = {
  __typename: 'CmsContentGroup';
  /** The content in this group */
  contents: Array<CmsContent>;
  /** Whether you can delete this group */
  current_ability_can_delete: Scalars['Boolean']['output'];
  /** Whether you can edit this group */
  current_ability_can_update: Scalars['Boolean']['output'];
  /** The ID of this content group */
  id: Scalars['ID']['output'];
  /** The name of this group */
  name: Scalars['String']['output'];
  /** The permissions granted on this group */
  permissions: Array<Permission>;
};

export type CmsContentGroupInput = {
  contents?: InputMaybe<Array<CmsContentInput>>;
  name?: InputMaybe<Scalars['String']['input']>;
};

export type CmsContentInput = {
  content_type: CmsContentTypeIndicator;
  id?: InputMaybe<Scalars['ID']['input']>;
};

export enum CmsContentTypeIndicator {
  CmsLayout = 'CmsLayout',
  CmsPartial = 'CmsPartial',
  Page = 'Page'
}

/** A file uploaded to a CMS site */
export type CmsFile = {
  __typename: 'CmsFile';
  /** Whether you can delete this file */
  current_ability_can_delete: Scalars['Boolean']['output'];
  /** The uploaded file */
  file: ActiveStorageAttachment;
  /** The ID of this CMS file */
  id: Scalars['ID']['output'];
};

/** A saved GraphQL query that CMS content can run */
export type CmsGraphqlQuery = {
  __typename: 'CmsGraphqlQuery';
  /** Notes about this query, visible only to people who can edit it */
  admin_notes?: Maybe<Scalars['String']['output']>;
  /** Whether you can delete this query */
  current_ability_can_delete: Scalars['Boolean']['output'];
  /** Whether you can edit this query */
  current_ability_can_update: Scalars['Boolean']['output'];
  /** The ID of this query */
  id: Scalars['ID']['output'];
  /** The name CMS content uses to refer to this query */
  identifier: Scalars['String']['output'];
  /** The GraphQL document */
  query: Scalars['String']['output'];
};

export type CmsGraphqlQueryInput = {
  admin_notes?: InputMaybe<Scalars['String']['input']>;
  identifier?: InputMaybe<Scalars['String']['input']>;
  query?: InputMaybe<Scalars['String']['input']>;
};

/** The template wrapped around the pages of a CMS site */
export type CmsLayout = {
  __typename: 'CmsLayout';
  /** Notes about this layout, visible only to people who can edit it */
  admin_notes?: Maybe<Scalars['String']['output']>;
  /** The Liquid template of this layout */
  content?: Maybe<Scalars['String']['output']>;
  /** This layout rendered for a path, ready to hold the app */
  content_html?: Maybe<Scalars['String']['output']>;
  /** This layout rendered with placeholders where the app's content goes */
  content_html_with_placeholders?: Maybe<Scalars['String']['output']>;
  /** Whether you can delete this layout */
  current_ability_can_delete: Scalars['Boolean']['output'];
  /** Whether you can edit this layout */
  current_ability_can_update: Scalars['Boolean']['output'];
  /** The ID of this layout */
  id: Scalars['ID']['output'];
  /** The name of this layout */
  name?: Maybe<Scalars['String']['output']>;
  /** The CSS classes for the navigation bar when this layout is used */
  navbar_classes?: Maybe<Scalars['String']['output']>;
};


/** The template wrapped around the pages of a CMS site */
export type CmsLayoutContent_HtmlArgs = {
  path?: InputMaybe<Scalars['String']['input']>;
};


/** The template wrapped around the pages of a CMS site */
export type CmsLayoutContent_Html_With_PlaceholdersArgs = {
  path?: InputMaybe<Scalars['String']['input']>;
};

export type CmsLayoutInput = {
  admin_notes?: InputMaybe<Scalars['String']['input']>;
  content?: InputMaybe<Scalars['String']['input']>;
  name?: InputMaybe<Scalars['String']['input']>;
  navbar_classes?: InputMaybe<Scalars['String']['input']>;
};

/** A link or section in a CMS navigation bar */
export type CmsNavigationItem = {
  __typename: 'CmsNavigationItem';
  /** The ID of this navigation item */
  id: Scalars['ID']['output'];
  /** The section containing this item, if it is inside one */
  navigation_section?: Maybe<CmsNavigationItem>;
  /** The page this item links to, if it is a link */
  page?: Maybe<Page>;
  /** Where this item appears relative to its siblings */
  position?: Maybe<Scalars['Int']['output']>;
  /** The text shown in the navigation bar */
  title?: Maybe<Scalars['String']['output']>;
};

export type CmsNavigationItemInput = {
  navigationSectionId?: InputMaybe<Scalars['ID']['input']>;
  pageId?: InputMaybe<Scalars['ID']['input']>;
  position?: InputMaybe<Scalars['Int']['input']>;
  title?: InputMaybe<Scalars['String']['input']>;
};

/**
 * A CMS parent is a web site managed by Intercode. It acts as a container for CMS content, such
 * as pages, partials, files, layouts, variables, content groups, and user-defined GraphQL queries.
 *
 * Most CMS parents are conventions, so their content will be convention-specific and scoped to
 * that convention's domain name. The exception to this is the root site, which is what Intercode
 * renders when there is no convention associated with the current domain name. (See the RootSite
 * object for more details about this.)
 */
export type CmsParent = {
  /** Returns the content block partial for the given content block name */
  blockPartial?: Maybe<CmsPartial>;
  /**
   * Finds a CMS content group by ID within the domain name of this HTTP request. If there is no
   * CMS content group with that ID, or the CMS content group is associated with a different
   * domain name, errors out.
   */
  cmsContentGroup: CmsContentGroup;
  /** Returns all CMS content groups within the current domain. */
  cmsContentGroups: Array<CmsContentGroup>;
  /** Returns all CMS files within the current domain. */
  cmsFiles: Array<CmsFile>;
  /** Returns all CMS GraphQL queries within the current domain. */
  cmsGraphqlQueries: Array<CmsGraphqlQuery>;
  /** Returns all CMS layouts within the current domain. */
  cmsLayouts: Array<CmsLayout>;
  /** Returns all CMS navigation items within the current domain. */
  cmsNavigationItems: Array<CmsNavigationItem>;
  /**
   * Finds a CMS page within the domain name of this HTTP request. Exactly one of the three
   * optional arguments (`id`, `slug`, and `rootPage`) must be specified. These each represent a
   * different way of finding a page. If the desired page can't be found within the current
   * domain name, errors out.
   */
  cmsPage: Page;
  /** Returns all CMS pages within the current domain. */
  cmsPages: Array<Page>;
  /** Returns all CMS partials within the current domain. */
  cmsPartials: Array<CmsPartial>;
  /** Returns all CMS variables within the current domain. */
  cmsVariables: Array<CmsVariable>;
  /** Returns the default CMS layout used in this domain. */
  defaultLayout: CmsLayout;
  /**
   * Returns the CMS layout to be used for a particular URL path within the current domain. (This
   * will be the page-specific layout if the URL corresponds to a page with a layout override, or
   * the default layout for the domain otherwise.)
   */
  effectiveCmsLayout: CmsLayout;
  /** Does a full-text search within this domain. */
  fullTextSearch: SearchResult;
  /** The ID of this object. */
  id: Scalars['ID']['output'];
  /**
   * Returns all the Liquid assigns for regular CMS page rendering in the current domain name.
   * This is a combination of globally-accessible Liquid assigns and domain-specific user-defined
   * CMS variables.
   */
  liquidAssigns: Array<LiquidAssign>;
  /** Given a Liquid text string, renders it to HTML and returns the result. */
  previewLiquid: Scalars['String']['output'];
  /** Given a Markdown text string, renders it to HTML and returns the result. */
  previewMarkdown: Scalars['String']['output'];
  /** The CMS page used for the root path (/) of this domain. */
  rootPage: Page;
  /**
   * Finds CMS content by partial name, case-insensitive, within the current domain's CMS content.
   * For example, in a convention that has a partial called `attendee_profile` and a page called
   * `info_for_attendees`, a search for `attendee` would return both of these.
   *
   * This query is always limited to a maximum of 10 results.
   */
  typeaheadSearchCmsContent: Array<CmsContent>;
};


/**
 * A CMS parent is a web site managed by Intercode. It acts as a container for CMS content, such
 * as pages, partials, files, layouts, variables, content groups, and user-defined GraphQL queries.
 *
 * Most CMS parents are conventions, so their content will be convention-specific and scoped to
 * that convention's domain name. The exception to this is the root site, which is what Intercode
 * renders when there is no convention associated with the current domain name. (See the RootSite
 * object for more details about this.)
 */
export type CmsParentBlockPartialArgs = {
  name: CmsPartialBlockName;
};


/**
 * A CMS parent is a web site managed by Intercode. It acts as a container for CMS content, such
 * as pages, partials, files, layouts, variables, content groups, and user-defined GraphQL queries.
 *
 * Most CMS parents are conventions, so their content will be convention-specific and scoped to
 * that convention's domain name. The exception to this is the root site, which is what Intercode
 * renders when there is no convention associated with the current domain name. (See the RootSite
 * object for more details about this.)
 */
export type CmsParentCmsContentGroupArgs = {
  id: Scalars['ID']['input'];
};


/**
 * A CMS parent is a web site managed by Intercode. It acts as a container for CMS content, such
 * as pages, partials, files, layouts, variables, content groups, and user-defined GraphQL queries.
 *
 * Most CMS parents are conventions, so their content will be convention-specific and scoped to
 * that convention's domain name. The exception to this is the root site, which is what Intercode
 * renders when there is no convention associated with the current domain name. (See the RootSite
 * object for more details about this.)
 */
export type CmsParentCmsPageArgs = {
  id?: InputMaybe<Scalars['ID']['input']>;
  rootPage?: InputMaybe<Scalars['Boolean']['input']>;
  slug?: InputMaybe<Scalars['String']['input']>;
};


/**
 * A CMS parent is a web site managed by Intercode. It acts as a container for CMS content, such
 * as pages, partials, files, layouts, variables, content groups, and user-defined GraphQL queries.
 *
 * Most CMS parents are conventions, so their content will be convention-specific and scoped to
 * that convention's domain name. The exception to this is the root site, which is what Intercode
 * renders when there is no convention associated with the current domain name. (See the RootSite
 * object for more details about this.)
 */
export type CmsParentEffectiveCmsLayoutArgs = {
  path: Scalars['String']['input'];
};


/**
 * A CMS parent is a web site managed by Intercode. It acts as a container for CMS content, such
 * as pages, partials, files, layouts, variables, content groups, and user-defined GraphQL queries.
 *
 * Most CMS parents are conventions, so their content will be convention-specific and scoped to
 * that convention's domain name. The exception to this is the root site, which is what Intercode
 * renders when there is no convention associated with the current domain name. (See the RootSite
 * object for more details about this.)
 */
export type CmsParentFullTextSearchArgs = {
  query: Scalars['String']['input'];
};


/**
 * A CMS parent is a web site managed by Intercode. It acts as a container for CMS content, such
 * as pages, partials, files, layouts, variables, content groups, and user-defined GraphQL queries.
 *
 * Most CMS parents are conventions, so their content will be convention-specific and scoped to
 * that convention's domain name. The exception to this is the root site, which is what Intercode
 * renders when there is no convention associated with the current domain name. (See the RootSite
 * object for more details about this.)
 */
export type CmsParentPreviewLiquidArgs = {
  content: Scalars['String']['input'];
};


/**
 * A CMS parent is a web site managed by Intercode. It acts as a container for CMS content, such
 * as pages, partials, files, layouts, variables, content groups, and user-defined GraphQL queries.
 *
 * Most CMS parents are conventions, so their content will be convention-specific and scoped to
 * that convention's domain name. The exception to this is the root site, which is what Intercode
 * renders when there is no convention associated with the current domain name. (See the RootSite
 * object for more details about this.)
 */
export type CmsParentPreviewMarkdownArgs = {
  eventId?: InputMaybe<Scalars['ID']['input']>;
  eventProposalId?: InputMaybe<Scalars['ID']['input']>;
  markdown: Scalars['String']['input'];
};


/**
 * A CMS parent is a web site managed by Intercode. It acts as a container for CMS content, such
 * as pages, partials, files, layouts, variables, content groups, and user-defined GraphQL queries.
 *
 * Most CMS parents are conventions, so their content will be convention-specific and scoped to
 * that convention's domain name. The exception to this is the root site, which is what Intercode
 * renders when there is no convention associated with the current domain name. (See the RootSite
 * object for more details about this.)
 */
export type CmsParentTypeaheadSearchCmsContentArgs = {
  name?: InputMaybe<Scalars['String']['input']>;
};

/** A reusable piece of Liquid that CMS content can include */
export type CmsPartial = {
  __typename: 'CmsPartial';
  /** Notes about this partial, visible only to people who can edit it */
  admin_notes?: Maybe<Scalars['String']['output']>;
  /** The Liquid source of this partial */
  content?: Maybe<Scalars['String']['output']>;
  /** The rendered content of this partial, in HTML format */
  content_html: Scalars['String']['output'];
  /** Whether you can delete this partial */
  current_ability_can_delete: Scalars['Boolean']['output'];
  /** Whether you can edit this partial */
  current_ability_can_update: Scalars['Boolean']['output'];
  /** The ID of this partial */
  id: Scalars['ID']['output'];
  /** The name CMS content uses to include this partial */
  name?: Maybe<Scalars['String']['output']>;
};

/** Reserved names for partials that will automatically be shown on certain pages if present */
export enum CmsPartialBlockName {
  /**
   * Content shown on top of the "update your account" and "create your account" forms. This is used by the "update your
   * account" pages as a way to clarify that your account is shared between multiple conventions.
   */
  AccountFormText = 'ACCOUNT_FORM_TEXT',
  /** Content shown on top of the "my signup queue" page. */
  MySignupQueueText = 'MY_SIGNUP_QUEUE_TEXT',
  /** Content shown on top of the convention schedule. */
  PreScheduleText = 'PRE_SCHEDULE_TEXT'
}

export type CmsPartialInput = {
  admin_notes?: InputMaybe<Scalars['String']['input']>;
  content?: InputMaybe<Scalars['String']['input']>;
  name?: InputMaybe<Scalars['String']['input']>;
};

/** A named value that CMS content can read */
export type CmsVariable = {
  __typename: 'CmsVariable';
  /** Whether you can delete this variable */
  current_ability_can_delete: Scalars['Boolean']['output'];
  /** Whether you can edit this variable */
  current_ability_can_update: Scalars['Boolean']['output'];
  /** The ID of this variable */
  id: Scalars['ID']['output'];
  /** The name of this variable */
  key: Scalars['String']['output'];
  /** The value, encoded as JSON */
  value_json: Scalars['String']['output'];
};

export type CmsVariableInput = {
  key: Scalars['String']['input'];
  value_json: Scalars['String']['input'];
};

export type ContactEmail = {
  __typename: 'ContactEmail';
  email: Scalars['String']['output'];
  formatted_address: Scalars['String']['output'];
  metadata_json: Scalars['Json']['output'];
  name?: Maybe<Scalars['String']['output']>;
};

/**
 * A Convention in Intercode is essentially a web site hosted by Intercode.  A Convention can represent an actual,
 * real-world convention (and this is probably the most common use case), but it can also represent a single event
 * (if the site_mode is set to single_event) or a series of events over time (if the site_mode is set to event_series).
 *
 * They're called Convention for historical reasons, because naming is hard.  Sorry.  It's probably best to think of
 * them as "web site."
 */
export type Convention = CmsParent & {
  __typename: 'Convention';
  /** Is this convention currently accepting event proposals? */
  accepting_proposals?: Maybe<Scalars['Boolean']['output']>;
  /** User profiles in this convention that can have a bio (because they're staff or event team members). */
  bio_eligible_user_con_profiles: Array<UserConProfile>;
  /** Returns the content block partial for the given content block name */
  blockPartial?: Maybe<CmsPartial>;
  /** Is this convention canceled? */
  canceled: Scalars['Boolean']['output'];
  /**
   * If this convention's email_mode is set to staff_emails_to_catch_all, all email sent to staff position email
   * addresses at this convention will be forwarded to this staff position.
   */
  catch_all_staff_position?: Maybe<StaffPosition>;
  /**
   * A clickwrap agreement, in Liquid format.  If present, users will have to agree to this before they're allowed to
   * use the web site.
   */
  clickwrap_agreement?: Maybe<Scalars['String']['output']>;
  /** The value of clickwrap_agreement, rendered as HTML. */
  clickwrap_agreement_html?: Maybe<Scalars['String']['output']>;
  /**
   * Finds a CMS content group by ID within the domain name of this HTTP request. If there is no
   * CMS content group with that ID, or the CMS content group is associated with a different
   * domain name, errors out.
   */
  cmsContentGroup: CmsContentGroup;
  /** Returns all CMS content groups within the current domain. */
  cmsContentGroups: Array<CmsContentGroup>;
  /** Returns all CMS files within the current domain. */
  cmsFiles: Array<CmsFile>;
  /** Returns all CMS GraphQL queries within the current domain. */
  cmsGraphqlQueries: Array<CmsGraphqlQuery>;
  /** Returns all CMS layouts within the current domain. */
  cmsLayouts: Array<CmsLayout>;
  /** Returns all CMS navigation items within the current domain. */
  cmsNavigationItems: Array<CmsNavigationItem>;
  /**
   * Finds a CMS page within the domain name of this HTTP request. Exactly one of the three
   * optional arguments (`id`, `slug`, and `rootPage`) must be specified. These each represent a
   * different way of finding a page. If the desired page can't be found within the current
   * domain name, errors out.
   */
  cmsPage: Page;
  /** Returns all CMS pages within the current domain. */
  cmsPages: Array<Page>;
  /** Returns all CMS partials within the current domain. */
  cmsPartials: Array<CmsPartial>;
  /** Returns all CMS variables within the current domain. */
  cmsVariables: Array<CmsVariable>;
  /** Find a coupon by ID. */
  coupon: Coupon;
  coupons_paginated: CouponsPagination;
  /** When this convention was created. */
  created_at?: Maybe<Scalars['Date']['output']>;
  /** Returns the default CMS layout used in this domain. */
  defaultLayout: CmsLayout;
  /** The ISO 4217 currency code used by default for products in this convention.  If null, defaults to USD. */
  default_currency_code?: Maybe<Scalars['String']['output']>;
  /** All the departments in this convention. */
  departments: Array<Department>;
  /** The domain name used for serving this convention web site. */
  domain?: Maybe<Scalars['String']['output']>;
  /**
   * Returns the CMS layout to be used for a particular URL path within the current domain. (This
   * will be the page-specific layout if the URL corresponds to a page with a layout override, or
   * the default layout for the domain otherwise.)
   */
  effectiveCmsLayout: CmsLayout;
  /** The default address that site emails will be sent from. */
  email_from: Scalars['String']['output'];
  /** How this convention site will handle incoming emails to its domain. */
  email_mode: EmailMode;
  /** When this convention ends. */
  ends_at?: Maybe<Scalars['Date']['output']>;
  /**
   * Finds an active event by ID in this convention. If there is no event with that ID in this
   * convention, or the event is no longer active, errors out.
   */
  event: Event;
  /** All the EventCategories in this convention. */
  event_categories: Array<EventCategory>;
  /**
   * If present, the site will automatically offer to set up forwarding email addresses for event teams under this
   * domain.
   */
  event_mailing_list_domain?: Maybe<Scalars['String']['output']>;
  /**
   * Finds an event proposal by ID in this convention. If there is no event proposal with that ID
   * in this convention, errors out.
   */
  event_proposal: EventProposal;
  event_proposals_paginated: EventProposalsPagination;
  /**
   * Returns all active events in convention associated with the domain name of this HTTP request.
   * Filterable by a range of start/finish times.
   *
   * **CAUTION:** this query can return a lot of data and take a long time. Please be careful
   * when using it.
   */
  events: Array<Event>;
  events_paginated: EventsPagination;
  /** The favicon that will be served to browsers on this site. */
  favicon?: Maybe<ActiveStorageAttachment>;
  /** @deprecated Please use the favicon field instead. */
  favicon_url?: Maybe<Scalars['String']['output']>;
  /**
   * Finds a form by ID in this convention. If there is no form with that ID in this convention,
   * errors out.
   */
  form: Form;
  /** All the forms in this convention. */
  forms: Array<Form>;
  /** Does a full-text search within this domain. */
  fullTextSearch: SearchResult;
  /** If true, this convention will not be listed in CMS content on the root site. */
  hidden: Scalars['Boolean']['output'];
  /** The ID of this convention. */
  id: Scalars['ID']['output'];
  /** The language to use for localized content in this site. */
  language: Scalars['String']['output'];
  /**
   * Returns all the Liquid assigns for regular CMS page rendering in the current domain name.
   * This is a combination of globally-accessible Liquid assigns and domain-specific user-defined
   * CMS variables.
   */
  liquidAssigns: Array<LiquidAssign>;
  /** The physical location of the convention, in GeoJSON format. */
  location?: Maybe<Scalars['Json']['output']>;
  /** A sub-object for accessing this convention's autogenerated mailing lists. */
  mailing_lists: MailingLists;
  /**
   * The schedule of how many signups are allowed in this convention and when.
   * @deprecated Please use SignupRound instead
   */
  maximum_event_signups?: Maybe<ScheduledValue>;
  /** The maximum number of tickets this convention can sell. */
  maximum_tickets?: Maybe<Scalars['Int']['output']>;
  /**
   * Returns the convention-specific profile for the current user within this convention. If no
   * user is signed in, returns null.
   */
  my_profile?: Maybe<UserConProfile>;
  /**
   * Returns all signup ranked choices for the current user within this convention. If no user is signed in,
   * returns an empty array.
   */
  my_signup_ranked_choices: Array<SignupRankedChoice>;
  /**
   * Returns all signup requests for the current user within this convention. If no user is signed in,
   * returns an empty array.
   */
  my_signup_requests: Array<SignupRequest>;
  /**
   * Returns all signups for the current user within this convention. If no user is signed in,
   * returns an empty array.
   */
  my_signups: Array<Signup>;
  /** The name of this convention. */
  name: Scalars['String']['output'];
  /** All the NotificationTemplates in this convention. */
  notification_templates: Array<NotificationTemplate>;
  /**
   * Returns all the Liquid assigns for rendering a particular notification event in this
   * convention. This is a combination of globally-accessible Liquid assigns, values specific
   * to that notification event, and convention-specific user-defined CMS variables.
   */
  notifier_liquid_assigns: Array<LiquidAssign>;
  /**
   * The image that will be served from this site using the `<meta property="og:image">` tag.  For more information
   * about OpenGraph, see https://ogp.me/.
   */
  open_graph_image?: Maybe<ActiveStorageAttachment>;
  /** @deprecated Please use the open_graph_image field instead. */
  open_graph_image_url?: Maybe<Scalars['String']['output']>;
  /** Find an order by ID. */
  order: Order;
  orders_paginated: OrdersPagination;
  /** The organization in charge of this convention. */
  organization?: Maybe<Organization>;
  /**
   * If present, a block of HTML content to show above the schedule on various schedule pages.
   * @deprecated Please use the blockPartial field instead.
   */
  pre_schedule_content_html?: Maybe<Scalars['String']['output']>;
  /** Given a Liquid text string, renders it to HTML and returns the result. */
  previewLiquid: Scalars['String']['output'];
  /** Given a Markdown text string, renders it to HTML and returns the result. */
  previewMarkdown: Scalars['String']['output'];
  /**
   * Given a Liquid text string and a notification event, renders the Liquid to HTML using the
   * current domain's CMS context as if it were the content for that notification type.
   */
  preview_notifier_liquid: Scalars['String']['output'];
  /**
   * Finds a product by ID in this convention. If there is no product with that ID in this
   * convention, errors out.
   */
  product: Product;
  /** Returns the products in this convention. */
  products: Array<Product>;
  /**
   * How many seconds before the first automated signup round to send a reminder to attendees who have ranked choices
   * queued but no ticket.  If null, no reminders will be sent.
   */
  queue_no_ticket_reminder_advance_seconds?: Maybe<Scalars['Int']['output']>;
  /**
   * The highest limit on total event signups that attendees can choose in their signup queue settings.  If null,
   * defaults to 10.
   */
  ranked_choice_max_total_signups?: Maybe<Scalars['Int']['output']>;
  /** A sub-object containing various reports that can be generated for this convention. */
  reports: ConventionReports;
  /** All the rooms in this convention. */
  rooms: Array<Room>;
  /** The CMS page used for the root path (/) of this domain. */
  rootPage: Page;
  /**
   * Finds an active run by ID in this convention. If there is no run with that ID in this
   * convention, or the run's event is no longer active, errors out.
   */
  run: Run;
  runs_paginated: RunsPagination;
  /** Who can currently see the event catalog? */
  show_event_list?: Maybe<ShowSchedule>;
  /** Who can currently see the event schedule? */
  show_schedule?: Maybe<ShowSchedule>;
  /**
   * Finds a signup by ID in this convention. If there is no signup with that ID in this
   * convention, errors out.
   */
  signup: Signup;
  /** The type of signup automation used for this convention. */
  signup_automation_mode: SignupAutomationMode;
  signup_changes_paginated: SignupChangesPagination;
  /** The number of signups in one state */
  signup_counts_by_state: Array<SignupCountByState>;
  /** The signup mode used for this convention. */
  signup_mode: SignupMode;
  /** In a moderated-signup convention, are signup requests currently allowed? */
  signup_requests_open: Scalars['Boolean']['output'];
  signup_requests_paginated: SignupRequestsPagination;
  /**
   * Finds a signup round by ID in this convention. If there is no signup round with that ID in this convention,
   * errors out.
   */
  signup_round: SignupRound;
  /** The signup rounds in this convention. */
  signup_rounds: Array<SignupRound>;
  /** The mode this convention site is operating in. */
  site_mode: SiteMode;
  /**
   * Finds a staff position by ID in this convention. If there is no staff position with that ID
   * in this convention, errors out.
   */
  staff_position: StaffPosition;
  /** All the staff positions in this convention. */
  staff_positions: Array<StaffPosition>;
  /** When this convention starts. */
  starts_at?: Maybe<Scalars['Date']['output']>;
  /** The Stripe account this convention uses for payments. */
  stripe_account?: Maybe<StripeAccount>;
  /** The ID of the Stripe account this convention uses for payments. */
  stripe_account_id?: Maybe<Scalars['String']['output']>;
  /** Is this convention's Stripe account in a state where the convention can accept payments? */
  stripe_account_ready_to_charge: Scalars['Boolean']['output'];
  /** The publishable key of this convention's Stripe account. */
  stripe_publishable_key?: Maybe<Scalars['String']['output']>;
  /** The word this convention uses for 'tickets'. */
  ticketNamePlural: Scalars['String']['output'];
  /** The mode used for ticket behaviors in this convention. */
  ticket_mode: TicketMode;
  /** The word this convention uses for 'ticket'. */
  ticket_name: Scalars['String']['output'];
  /** All the ticket types in this convention. */
  ticket_types: Array<TicketType>;
  /** Can users currently buy tickets to this convention? */
  tickets_available_for_purchase: Scalars['Boolean']['output'];
  /** The mode used for time zone display and time conversion behavior in this site. */
  timezone_mode: TimezoneMode;
  /** The home time zone of this convention. */
  timezone_name?: Maybe<Scalars['String']['output']>;
  /**
   * Finds CMS content by partial name, case-insensitive, within the current domain's CMS content.
   * For example, in a convention that has a partial called `attendee_profile` and a page called
   * `info_for_attendees`, a search for `attendee` would return both of these.
   *
   * This query is always limited to a maximum of 10 results.
   */
  typeaheadSearchCmsContent: Array<CmsContent>;
  /** When this convention was last modified. */
  updated_at?: Maybe<Scalars['Date']['output']>;
  /** Find a UserActivityAlert by ID. */
  user_activity_alert: UserActivityAlert;
  /** All the UserActivityAlerts in this convention. */
  user_activity_alerts: Array<UserActivityAlert>;
  /**
   * Finds a UserConProfile by ID in the convention associated with this convention. If there is
   * no UserConProfile with that ID in this convention, errors out.
   */
  user_con_profile: UserConProfile;
  /**
   * Finds a UserConProfile by user ID in the convention associated with this convention. If
   * there is no UserConProfile with that user ID in this convention, errors out.
   */
  user_con_profile_by_user_id: UserConProfile;
  /** The form used for user profiles in this convention. */
  user_con_profile_form: Form;
  user_con_profiles_paginated: UserConProfilesPagination;
};


/**
 * A Convention in Intercode is essentially a web site hosted by Intercode.  A Convention can represent an actual,
 * real-world convention (and this is probably the most common use case), but it can also represent a single event
 * (if the site_mode is set to single_event) or a series of events over time (if the site_mode is set to event_series).
 *
 * They're called Convention for historical reasons, because naming is hard.  Sorry.  It's probably best to think of
 * them as "web site."
 */
export type ConventionBlockPartialArgs = {
  name: CmsPartialBlockName;
};


/**
 * A Convention in Intercode is essentially a web site hosted by Intercode.  A Convention can represent an actual,
 * real-world convention (and this is probably the most common use case), but it can also represent a single event
 * (if the site_mode is set to single_event) or a series of events over time (if the site_mode is set to event_series).
 *
 * They're called Convention for historical reasons, because naming is hard.  Sorry.  It's probably best to think of
 * them as "web site."
 */
export type ConventionCmsContentGroupArgs = {
  id: Scalars['ID']['input'];
};


/**
 * A Convention in Intercode is essentially a web site hosted by Intercode.  A Convention can represent an actual,
 * real-world convention (and this is probably the most common use case), but it can also represent a single event
 * (if the site_mode is set to single_event) or a series of events over time (if the site_mode is set to event_series).
 *
 * They're called Convention for historical reasons, because naming is hard.  Sorry.  It's probably best to think of
 * them as "web site."
 */
export type ConventionCmsPageArgs = {
  id?: InputMaybe<Scalars['ID']['input']>;
  rootPage?: InputMaybe<Scalars['Boolean']['input']>;
  slug?: InputMaybe<Scalars['String']['input']>;
};


/**
 * A Convention in Intercode is essentially a web site hosted by Intercode.  A Convention can represent an actual,
 * real-world convention (and this is probably the most common use case), but it can also represent a single event
 * (if the site_mode is set to single_event) or a series of events over time (if the site_mode is set to event_series).
 *
 * They're called Convention for historical reasons, because naming is hard.  Sorry.  It's probably best to think of
 * them as "web site."
 */
export type ConventionCouponArgs = {
  id: Scalars['ID']['input'];
};


/**
 * A Convention in Intercode is essentially a web site hosted by Intercode.  A Convention can represent an actual,
 * real-world convention (and this is probably the most common use case), but it can also represent a single event
 * (if the site_mode is set to single_event) or a series of events over time (if the site_mode is set to event_series).
 *
 * They're called Convention for historical reasons, because naming is hard.  Sorry.  It's probably best to think of
 * them as "web site."
 */
export type ConventionCoupons_PaginatedArgs = {
  filters?: InputMaybe<CouponFiltersInput>;
  page?: InputMaybe<Scalars['Int']['input']>;
  per_page?: InputMaybe<Scalars['Int']['input']>;
  sort?: InputMaybe<Array<SortInput>>;
};


/**
 * A Convention in Intercode is essentially a web site hosted by Intercode.  A Convention can represent an actual,
 * real-world convention (and this is probably the most common use case), but it can also represent a single event
 * (if the site_mode is set to single_event) or a series of events over time (if the site_mode is set to event_series).
 *
 * They're called Convention for historical reasons, because naming is hard.  Sorry.  It's probably best to think of
 * them as "web site."
 */
export type ConventionEffectiveCmsLayoutArgs = {
  path: Scalars['String']['input'];
};


/**
 * A Convention in Intercode is essentially a web site hosted by Intercode.  A Convention can represent an actual,
 * real-world convention (and this is probably the most common use case), but it can also represent a single event
 * (if the site_mode is set to single_event) or a series of events over time (if the site_mode is set to event_series).
 *
 * They're called Convention for historical reasons, because naming is hard.  Sorry.  It's probably best to think of
 * them as "web site."
 */
export type ConventionEventArgs = {
  id: Scalars['ID']['input'];
};


/**
 * A Convention in Intercode is essentially a web site hosted by Intercode.  A Convention can represent an actual,
 * real-world convention (and this is probably the most common use case), but it can also represent a single event
 * (if the site_mode is set to single_event) or a series of events over time (if the site_mode is set to event_series).
 *
 * They're called Convention for historical reasons, because naming is hard.  Sorry.  It's probably best to think of
 * them as "web site."
 */
export type ConventionEvent_CategoriesArgs = {
  current_ability_can_read_event_proposals?: InputMaybe<Scalars['Boolean']['input']>;
};


/**
 * A Convention in Intercode is essentially a web site hosted by Intercode.  A Convention can represent an actual,
 * real-world convention (and this is probably the most common use case), but it can also represent a single event
 * (if the site_mode is set to single_event) or a series of events over time (if the site_mode is set to event_series).
 *
 * They're called Convention for historical reasons, because naming is hard.  Sorry.  It's probably best to think of
 * them as "web site."
 */
export type ConventionEvent_ProposalArgs = {
  id: Scalars['ID']['input'];
};


/**
 * A Convention in Intercode is essentially a web site hosted by Intercode.  A Convention can represent an actual,
 * real-world convention (and this is probably the most common use case), but it can also represent a single event
 * (if the site_mode is set to single_event) or a series of events over time (if the site_mode is set to event_series).
 *
 * They're called Convention for historical reasons, because naming is hard.  Sorry.  It's probably best to think of
 * them as "web site."
 */
export type ConventionEvent_Proposals_PaginatedArgs = {
  filters?: InputMaybe<EventProposalFiltersInput>;
  page?: InputMaybe<Scalars['Int']['input']>;
  per_page?: InputMaybe<Scalars['Int']['input']>;
  sort?: InputMaybe<Array<SortInput>>;
};


/**
 * A Convention in Intercode is essentially a web site hosted by Intercode.  A Convention can represent an actual,
 * real-world convention (and this is probably the most common use case), but it can also represent a single event
 * (if the site_mode is set to single_event) or a series of events over time (if the site_mode is set to event_series).
 *
 * They're called Convention for historical reasons, because naming is hard.  Sorry.  It's probably best to think of
 * them as "web site."
 */
export type ConventionEventsArgs = {
  filters?: InputMaybe<EventFiltersInput>;
  finish?: InputMaybe<Scalars['Date']['input']>;
  includeDropped?: InputMaybe<Scalars['Boolean']['input']>;
  start?: InputMaybe<Scalars['Date']['input']>;
};


/**
 * A Convention in Intercode is essentially a web site hosted by Intercode.  A Convention can represent an actual,
 * real-world convention (and this is probably the most common use case), but it can also represent a single event
 * (if the site_mode is set to single_event) or a series of events over time (if the site_mode is set to event_series).
 *
 * They're called Convention for historical reasons, because naming is hard.  Sorry.  It's probably best to think of
 * them as "web site."
 */
export type ConventionEvents_PaginatedArgs = {
  filters?: InputMaybe<EventFiltersInput>;
  page?: InputMaybe<Scalars['Int']['input']>;
  per_page?: InputMaybe<Scalars['Int']['input']>;
  sort?: InputMaybe<Array<SortInput>>;
};


/**
 * A Convention in Intercode is essentially a web site hosted by Intercode.  A Convention can represent an actual,
 * real-world convention (and this is probably the most common use case), but it can also represent a single event
 * (if the site_mode is set to single_event) or a series of events over time (if the site_mode is set to event_series).
 *
 * They're called Convention for historical reasons, because naming is hard.  Sorry.  It's probably best to think of
 * them as "web site."
 */
export type ConventionFormArgs = {
  id: Scalars['ID']['input'];
};


/**
 * A Convention in Intercode is essentially a web site hosted by Intercode.  A Convention can represent an actual,
 * real-world convention (and this is probably the most common use case), but it can also represent a single event
 * (if the site_mode is set to single_event) or a series of events over time (if the site_mode is set to event_series).
 *
 * They're called Convention for historical reasons, because naming is hard.  Sorry.  It's probably best to think of
 * them as "web site."
 */
export type ConventionFullTextSearchArgs = {
  query: Scalars['String']['input'];
};


/**
 * A Convention in Intercode is essentially a web site hosted by Intercode.  A Convention can represent an actual,
 * real-world convention (and this is probably the most common use case), but it can also represent a single event
 * (if the site_mode is set to single_event) or a series of events over time (if the site_mode is set to event_series).
 *
 * They're called Convention for historical reasons, because naming is hard.  Sorry.  It's probably best to think of
 * them as "web site."
 */
export type ConventionNotifier_Liquid_AssignsArgs = {
  eventKey: NotificationEventKey;
};


/**
 * A Convention in Intercode is essentially a web site hosted by Intercode.  A Convention can represent an actual,
 * real-world convention (and this is probably the most common use case), but it can also represent a single event
 * (if the site_mode is set to single_event) or a series of events over time (if the site_mode is set to event_series).
 *
 * They're called Convention for historical reasons, because naming is hard.  Sorry.  It's probably best to think of
 * them as "web site."
 */
export type ConventionOrderArgs = {
  id: Scalars['ID']['input'];
};


/**
 * A Convention in Intercode is essentially a web site hosted by Intercode.  A Convention can represent an actual,
 * real-world convention (and this is probably the most common use case), but it can also represent a single event
 * (if the site_mode is set to single_event) or a series of events over time (if the site_mode is set to event_series).
 *
 * They're called Convention for historical reasons, because naming is hard.  Sorry.  It's probably best to think of
 * them as "web site."
 */
export type ConventionOrders_PaginatedArgs = {
  filters?: InputMaybe<OrderFiltersInput>;
  page?: InputMaybe<Scalars['Int']['input']>;
  per_page?: InputMaybe<Scalars['Int']['input']>;
  sort?: InputMaybe<Array<SortInput>>;
};


/**
 * A Convention in Intercode is essentially a web site hosted by Intercode.  A Convention can represent an actual,
 * real-world convention (and this is probably the most common use case), but it can also represent a single event
 * (if the site_mode is set to single_event) or a series of events over time (if the site_mode is set to event_series).
 *
 * They're called Convention for historical reasons, because naming is hard.  Sorry.  It's probably best to think of
 * them as "web site."
 */
export type ConventionPreviewLiquidArgs = {
  content: Scalars['String']['input'];
};


/**
 * A Convention in Intercode is essentially a web site hosted by Intercode.  A Convention can represent an actual,
 * real-world convention (and this is probably the most common use case), but it can also represent a single event
 * (if the site_mode is set to single_event) or a series of events over time (if the site_mode is set to event_series).
 *
 * They're called Convention for historical reasons, because naming is hard.  Sorry.  It's probably best to think of
 * them as "web site."
 */
export type ConventionPreviewMarkdownArgs = {
  eventId?: InputMaybe<Scalars['ID']['input']>;
  eventProposalId?: InputMaybe<Scalars['ID']['input']>;
  markdown: Scalars['String']['input'];
};


/**
 * A Convention in Intercode is essentially a web site hosted by Intercode.  A Convention can represent an actual,
 * real-world convention (and this is probably the most common use case), but it can also represent a single event
 * (if the site_mode is set to single_event) or a series of events over time (if the site_mode is set to event_series).
 *
 * They're called Convention for historical reasons, because naming is hard.  Sorry.  It's probably best to think of
 * them as "web site."
 */
export type ConventionPreview_Notifier_LiquidArgs = {
  content: Scalars['String']['input'];
  eventKey: NotificationEventKey;
};


/**
 * A Convention in Intercode is essentially a web site hosted by Intercode.  A Convention can represent an actual,
 * real-world convention (and this is probably the most common use case), but it can also represent a single event
 * (if the site_mode is set to single_event) or a series of events over time (if the site_mode is set to event_series).
 *
 * They're called Convention for historical reasons, because naming is hard.  Sorry.  It's probably best to think of
 * them as "web site."
 */
export type ConventionProductArgs = {
  id: Scalars['ID']['input'];
};


/**
 * A Convention in Intercode is essentially a web site hosted by Intercode.  A Convention can represent an actual,
 * real-world convention (and this is probably the most common use case), but it can also represent a single event
 * (if the site_mode is set to single_event) or a series of events over time (if the site_mode is set to event_series).
 *
 * They're called Convention for historical reasons, because naming is hard.  Sorry.  It's probably best to think of
 * them as "web site."
 */
export type ConventionProductsArgs = {
  only_available?: InputMaybe<Scalars['Boolean']['input']>;
  only_ticket_providing?: InputMaybe<Scalars['Boolean']['input']>;
};


/**
 * A Convention in Intercode is essentially a web site hosted by Intercode.  A Convention can represent an actual,
 * real-world convention (and this is probably the most common use case), but it can also represent a single event
 * (if the site_mode is set to single_event) or a series of events over time (if the site_mode is set to event_series).
 *
 * They're called Convention for historical reasons, because naming is hard.  Sorry.  It's probably best to think of
 * them as "web site."
 */
export type ConventionRunArgs = {
  id: Scalars['ID']['input'];
};


/**
 * A Convention in Intercode is essentially a web site hosted by Intercode.  A Convention can represent an actual,
 * real-world convention (and this is probably the most common use case), but it can also represent a single event
 * (if the site_mode is set to single_event) or a series of events over time (if the site_mode is set to event_series).
 *
 * They're called Convention for historical reasons, because naming is hard.  Sorry.  It's probably best to think of
 * them as "web site."
 */
export type ConventionRuns_PaginatedArgs = {
  filters?: InputMaybe<RunFiltersInput>;
  page?: InputMaybe<Scalars['Int']['input']>;
  per_page?: InputMaybe<Scalars['Int']['input']>;
  sort?: InputMaybe<Array<SortInput>>;
};


/**
 * A Convention in Intercode is essentially a web site hosted by Intercode.  A Convention can represent an actual,
 * real-world convention (and this is probably the most common use case), but it can also represent a single event
 * (if the site_mode is set to single_event) or a series of events over time (if the site_mode is set to event_series).
 *
 * They're called Convention for historical reasons, because naming is hard.  Sorry.  It's probably best to think of
 * them as "web site."
 */
export type ConventionSignupArgs = {
  id: Scalars['ID']['input'];
};


/**
 * A Convention in Intercode is essentially a web site hosted by Intercode.  A Convention can represent an actual,
 * real-world convention (and this is probably the most common use case), but it can also represent a single event
 * (if the site_mode is set to single_event) or a series of events over time (if the site_mode is set to event_series).
 *
 * They're called Convention for historical reasons, because naming is hard.  Sorry.  It's probably best to think of
 * them as "web site."
 */
export type ConventionSignup_Changes_PaginatedArgs = {
  filters?: InputMaybe<SignupChangeFiltersInput>;
  page?: InputMaybe<Scalars['Int']['input']>;
  per_page?: InputMaybe<Scalars['Int']['input']>;
  sort?: InputMaybe<Array<SortInput>>;
};


/**
 * A Convention in Intercode is essentially a web site hosted by Intercode.  A Convention can represent an actual,
 * real-world convention (and this is probably the most common use case), but it can also represent a single event
 * (if the site_mode is set to single_event) or a series of events over time (if the site_mode is set to event_series).
 *
 * They're called Convention for historical reasons, because naming is hard.  Sorry.  It's probably best to think of
 * them as "web site."
 */
export type ConventionSignup_Requests_PaginatedArgs = {
  filters?: InputMaybe<SignupRequestFiltersInput>;
  page?: InputMaybe<Scalars['Int']['input']>;
  per_page?: InputMaybe<Scalars['Int']['input']>;
  sort?: InputMaybe<Array<SortInput>>;
};


/**
 * A Convention in Intercode is essentially a web site hosted by Intercode.  A Convention can represent an actual,
 * real-world convention (and this is probably the most common use case), but it can also represent a single event
 * (if the site_mode is set to single_event) or a series of events over time (if the site_mode is set to event_series).
 *
 * They're called Convention for historical reasons, because naming is hard.  Sorry.  It's probably best to think of
 * them as "web site."
 */
export type ConventionSignup_RoundArgs = {
  id: Scalars['ID']['input'];
};


/**
 * A Convention in Intercode is essentially a web site hosted by Intercode.  A Convention can represent an actual,
 * real-world convention (and this is probably the most common use case), but it can also represent a single event
 * (if the site_mode is set to single_event) or a series of events over time (if the site_mode is set to event_series).
 *
 * They're called Convention for historical reasons, because naming is hard.  Sorry.  It's probably best to think of
 * them as "web site."
 */
export type ConventionStaff_PositionArgs = {
  id: Scalars['ID']['input'];
};


/**
 * A Convention in Intercode is essentially a web site hosted by Intercode.  A Convention can represent an actual,
 * real-world convention (and this is probably the most common use case), but it can also represent a single event
 * (if the site_mode is set to single_event) or a series of events over time (if the site_mode is set to event_series).
 *
 * They're called Convention for historical reasons, because naming is hard.  Sorry.  It's probably best to think of
 * them as "web site."
 */
export type ConventionTypeaheadSearchCmsContentArgs = {
  name?: InputMaybe<Scalars['String']['input']>;
};


/**
 * A Convention in Intercode is essentially a web site hosted by Intercode.  A Convention can represent an actual,
 * real-world convention (and this is probably the most common use case), but it can also represent a single event
 * (if the site_mode is set to single_event) or a series of events over time (if the site_mode is set to event_series).
 *
 * They're called Convention for historical reasons, because naming is hard.  Sorry.  It's probably best to think of
 * them as "web site."
 */
export type ConventionUser_Activity_AlertArgs = {
  id: Scalars['ID']['input'];
};


/**
 * A Convention in Intercode is essentially a web site hosted by Intercode.  A Convention can represent an actual,
 * real-world convention (and this is probably the most common use case), but it can also represent a single event
 * (if the site_mode is set to single_event) or a series of events over time (if the site_mode is set to event_series).
 *
 * They're called Convention for historical reasons, because naming is hard.  Sorry.  It's probably best to think of
 * them as "web site."
 */
export type ConventionUser_Con_ProfileArgs = {
  id: Scalars['ID']['input'];
};


/**
 * A Convention in Intercode is essentially a web site hosted by Intercode.  A Convention can represent an actual,
 * real-world convention (and this is probably the most common use case), but it can also represent a single event
 * (if the site_mode is set to single_event) or a series of events over time (if the site_mode is set to event_series).
 *
 * They're called Convention for historical reasons, because naming is hard.  Sorry.  It's probably best to think of
 * them as "web site."
 */
export type ConventionUser_Con_Profile_By_User_IdArgs = {
  userId: Scalars['ID']['input'];
};


/**
 * A Convention in Intercode is essentially a web site hosted by Intercode.  A Convention can represent an actual,
 * real-world convention (and this is probably the most common use case), but it can also represent a single event
 * (if the site_mode is set to single_event) or a series of events over time (if the site_mode is set to event_series).
 *
 * They're called Convention for historical reasons, because naming is hard.  Sorry.  It's probably best to think of
 * them as "web site."
 */
export type ConventionUser_Con_Profiles_PaginatedArgs = {
  filters?: InputMaybe<UserConProfileFiltersInput>;
  page?: InputMaybe<Scalars['Int']['input']>;
  per_page?: InputMaybe<Scalars['Int']['input']>;
  sort?: InputMaybe<Array<SortInput>>;
};

export type ConventionFiltersInput = {
  name?: InputMaybe<Scalars['String']['input']>;
  organization_name?: InputMaybe<Scalars['String']['input']>;
};

/** An input for creating or modifying Conventions. */
export type ConventionInput = {
  /** Is this convention currently accepting event proposals? */
  accepting_proposals?: InputMaybe<Scalars['Boolean']['input']>;
  /** The ID of the StaffPosition to set as the catch-all for inbound emails. */
  catchAllStaffPositionId?: InputMaybe<Scalars['ID']['input']>;
  /** The clickwrap agreement for the convention, in Liquid format. */
  clickwrap_agreement?: InputMaybe<Scalars['String']['input']>;
  /** The ISO 4217 currency code to use as the default for products in this convention. */
  defaultCurrencyCode?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the CmsLayout to use as the default layout for pages in this convention. */
  defaultLayoutId?: InputMaybe<Scalars['ID']['input']>;
  /** The domain name to use for serving this convention web site. */
  domain?: InputMaybe<Scalars['String']['input']>;
  /** The default address to send site emails from. */
  email_from?: InputMaybe<Scalars['String']['input']>;
  /** How this convention site should handle incoming emails to its domain. */
  email_mode?: InputMaybe<EmailMode>;
  /** When this convention ends. */
  ends_at?: InputMaybe<Scalars['Date']['input']>;
  /** A domain to use to set up forwarding email addresses for event teams. */
  event_mailing_list_domain?: InputMaybe<Scalars['String']['input']>;
  /** A favicon image to serve to browsers on this site. */
  favicon?: InputMaybe<Scalars['Upload']['input']>;
  /** Should this event be hidden from CMS content on the root site? */
  hidden?: InputMaybe<Scalars['Boolean']['input']>;
  /** The language code to use for localized content in this site (e.g. 'en' for English, 'es' for Spanish). */
  language?: InputMaybe<Scalars['String']['input']>;
  /** The physical location of this convention, in GeoJSON format. */
  location?: InputMaybe<Scalars['Json']['input']>;
  /**
   * The schedule of how many signups are allowed in this convention and when.
   * @deprecated Please use SignupRound instead
   */
  maximum_event_signups?: InputMaybe<ScheduledValueInput>;
  /** The maximum number of tickets this convention should be able to sell. */
  maximum_tickets?: InputMaybe<Scalars['Int']['input']>;
  /** The name of this convention. */
  name?: InputMaybe<Scalars['String']['input']>;
  /**
   * The image that should be served from this site using the `<meta property="og:image">` tag.  For more information
   * about OpenGraph, see https://ogp.me/.
   */
  openGraphImage?: InputMaybe<Scalars['Upload']['input']>;
  /**
   * How many seconds before the first automated signup round to send a reminder to attendees who have ranked choices
   * queued but no ticket.  If null, no reminders will be sent.
   */
  queue_no_ticket_reminder_advance_seconds?: InputMaybe<Scalars['Int']['input']>;
  /**
   * The highest limit on total event signups that attendees can choose in their signup queue settings.  If null,
   * defaults to 10.
   */
  ranked_choice_max_total_signups?: InputMaybe<Scalars['Int']['input']>;
  /** The ID of the Page to serve at the root path (/) of this convention site. */
  rootPageId?: InputMaybe<Scalars['ID']['input']>;
  /** Who should be able to see the event catalog? */
  show_event_list?: InputMaybe<ShowSchedule>;
  /** Who should be able to see the event schedule? */
  show_schedule?: InputMaybe<ShowSchedule>;
  /** The type of signup automation to use for this convention. */
  signup_automation_mode?: InputMaybe<SignupAutomationMode>;
  /** The signup mode to use for this convention. */
  signup_mode?: InputMaybe<SignupMode>;
  /** In a moderated-signup convention, should signup requests currently be allowed? */
  signup_requests_open?: InputMaybe<Scalars['Boolean']['input']>;
  /** The mode this convention site should operate in. */
  site_mode?: InputMaybe<SiteMode>;
  /** When this convention starts. */
  starts_at?: InputMaybe<Scalars['Date']['input']>;
  /** The mode to use for ticket behaviors in this convention. */
  ticket_mode?: InputMaybe<TicketMode>;
  /** The word this convention should use for 'ticket'. */
  ticket_name?: InputMaybe<Scalars['String']['input']>;
  /** The mode to use for time zone display and time conversion behavior in this site. */
  timezone_mode?: InputMaybe<TimezoneMode>;
  /** The home time zone for this convention. */
  timezone_name?: InputMaybe<Scalars['String']['input']>;
};

/** Reports that can be queried against a convention. */
export type ConventionReports = {
  __typename: 'ConventionReports';
  /** A report of all tickets provided by events at this convention. */
  event_provided_tickets: Array<EventProvidedTicketList>;
  /** A report of events people signed up for along with which numbered choice they were for that person. */
  events_by_choice: Array<EventWithChoiceCounts>;
  /** A report of attendees split into those who are new to this organization's conventions and those who have attended before. */
  new_and_returning_attendees: NewAndReturningAttendees;
  /** The data for the printable reports. */
  printable: PrintableReports;
  /** A breakdown of all product and ticket sales in this convention. */
  sales_count_by_product_and_payment_amount: Array<SalesCountByProductAndPaymentAmount>;
  /** The total revenue taken in by this convention, optionally filtered by various parameters. */
  sum_revenue: Money;
  /** @deprecated This only takes ticket sales into account.  Please use the sales_count_by_product_and_payment_amount field instead. */
  ticket_count_by_type_and_payment_amount: Array<TicketCountByTypeAndPaymentAmount>;
  /** @deprecated This only takes ticket sales into account.  Please use the sum_revenue field instead. */
  total_revenue: Money;
};


/** Reports that can be queried against a convention. */
export type ConventionReportsSum_RevenueArgs = {
  orderStatuses?: InputMaybe<Array<OrderStatus>>;
  productIds?: InputMaybe<Array<Scalars['ID']['input']>>;
};

/** One page of a longer list of results */
export type ConventionsPagination = PaginationInterface & {
  __typename: 'ConventionsPagination';
  /** The number of the page currently being returned in this query */
  current_page: Scalars['Int']['output'];
  /** The results on this page */
  entries: Array<Convention>;
  /** The number of items per page currently being returned in this query */
  per_page: Scalars['Int']['output'];
  /** The total number of items in the paginated list (across all pages) */
  total_entries: Scalars['Int']['output'];
  /** The total number of pages in the paginated list */
  total_pages: Scalars['Int']['output'];
};

/** Autogenerated input type of ConvertTicketToEventProvided */
export type ConvertTicketToEventProvidedInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the event. */
  eventId?: InputMaybe<Scalars['ID']['input']>;
  /** The ID of the ticket type. */
  ticketTypeId?: InputMaybe<Scalars['ID']['input']>;
  /** The ID of the user profile. */
  userConProfileId?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of ConvertTicketToEventProvided. */
export type ConvertTicketToEventProvidedPayload = {
  __typename: 'ConvertTicketToEventProvidedPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The ticket we deleted in order to provide a new ticket */
  deleted_ticket: Ticket;
  /** How the refund went. */
  refund_status: RefundStatus;
  /** The new ticket we just provided */
  ticket: Ticket;
};

/** A discount code that can be applied to orders */
export type Coupon = {
  __typename: 'Coupon';
  /** The code people enter to use this coupon */
  code: Scalars['String']['output'];
  /** The convention this coupon belongs to */
  convention: Convention;
  /** When this coupon stops working, if it expires */
  expires_at?: Maybe<Scalars['Date']['output']>;
  /** The amount this coupon takes off, if it is a fixed-amount discount */
  fixed_amount?: Maybe<Money>;
  /** The ID of this coupon */
  id: Scalars['ID']['output'];
  /** The percentage this coupon takes off, if it is a percentage discount */
  percent_discount?: Maybe<Scalars['BigDecimal']['output']>;
  /** The product this coupon gives away for free, if any */
  provides_product?: Maybe<Product>;
  /** The maximum number of times this coupon can be used, if limited */
  usage_limit?: Maybe<Scalars['Int']['output']>;
};

/** A coupon that has been applied to an order */
export type CouponApplication = {
  __typename: 'CouponApplication';
  /** The coupon that was applied */
  coupon: Coupon;
  /** How much the coupon takes off the order */
  discount: Money;
  /** The ID of this coupon application */
  id: Scalars['ID']['output'];
  /** The order the coupon was applied to */
  order: Order;
};

export type CouponFiltersInput = {
  code?: InputMaybe<Scalars['String']['input']>;
};

export type CouponInput = {
  code?: InputMaybe<Scalars['String']['input']>;
  expires_at?: InputMaybe<Scalars['Date']['input']>;
  fixed_amount?: InputMaybe<MoneyInput>;
  percent_discount?: InputMaybe<Scalars['BigDecimal']['input']>;
  providesProductId?: InputMaybe<Scalars['ID']['input']>;
  usage_limit?: InputMaybe<Scalars['Int']['input']>;
};

/** One page of a longer list of results */
export type CouponsPagination = PaginationInterface & {
  __typename: 'CouponsPagination';
  /** The number of the page currently being returned in this query */
  current_page: Scalars['Int']['output'];
  /** The results on this page */
  entries: Array<Coupon>;
  /** The number of items per page currently being returned in this query */
  per_page: Scalars['Int']['output'];
  /** The total number of items in the paginated list (across all pages) */
  total_entries: Scalars['Int']['output'];
  /** The total number of pages in the paginated list */
  total_pages: Scalars['Int']['output'];
};

/** Autogenerated input type of CreateCmsContentGroup */
export type CreateCmsContentGroupInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The attributes for the new cms content group. */
  cms_content_group: CmsContentGroupInput;
  /** The permissions to set. */
  permissions?: InputMaybe<Array<PermissionInput>>;
};

/** Autogenerated return type of CreateCmsContentGroup. */
export type CreateCmsContentGroupPayload = {
  __typename: 'CreateCmsContentGroupPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The cms content group that was created. */
  cms_content_group: CmsContentGroup;
};

/** Autogenerated input type of CreateCmsFile */
export type CreateCmsFileInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /**
   * The file to upload.
   * @deprecated Migrating to ActiveStorage direct uploads; please use signed_blob_id instead
   */
  file?: InputMaybe<Scalars['Upload']['input']>;
  /** The signed ID of the uploaded file. */
  signedBlobId?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of CreateCmsFile. */
export type CreateCmsFilePayload = {
  __typename: 'CreateCmsFilePayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The cms file that was created. */
  cms_file: CmsFile;
};

/** Autogenerated input type of CreateCmsGraphqlQuery */
export type CreateCmsGraphqlQueryInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The CMS GraphQL query to create. */
  query: CmsGraphqlQueryInput;
};

/** Autogenerated return type of CreateCmsGraphqlQuery. */
export type CreateCmsGraphqlQueryPayload = {
  __typename: 'CreateCmsGraphqlQueryPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The root query, for refetching data after this change. */
  query: CmsGraphqlQuery;
};

/** Autogenerated input type of CreateCmsLayout */
export type CreateCmsLayoutInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The attributes for the new cms layout. */
  cms_layout: CmsLayoutInput;
};

/** Autogenerated return type of CreateCmsLayout. */
export type CreateCmsLayoutPayload = {
  __typename: 'CreateCmsLayoutPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The cms layout that was created. */
  cms_layout: CmsLayout;
};

/** Autogenerated input type of CreateCmsNavigationItem */
export type CreateCmsNavigationItemInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The attributes for the new cms navigation item. */
  cms_navigation_item: CmsNavigationItemInput;
};

/** Autogenerated return type of CreateCmsNavigationItem. */
export type CreateCmsNavigationItemPayload = {
  __typename: 'CreateCmsNavigationItemPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The cms navigation item that was created. */
  cms_navigation_item: CmsNavigationItem;
};

/** Autogenerated input type of CreateCmsPartial */
export type CreateCmsPartialInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The attributes for the partial to create */
  cms_partial: CmsPartialInput;
  /** If present, uses the given CmsPartialBlockName to as the name rather than the one given in cms_partial */
  partial_block_name?: InputMaybe<CmsPartialBlockName>;
};

/** Autogenerated return type of CreateCmsPartial. */
export type CreateCmsPartialPayload = {
  __typename: 'CreateCmsPartialPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The partial that was just created */
  cms_partial: CmsPartial;
};

/** Autogenerated input type of CreateConvention */
export type CreateConventionInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of an existing convention to copy settings and content from, if any. */
  cloneConventionId?: InputMaybe<Scalars['ID']['input']>;
  /** The name of the CMS content set to load. */
  cms_content_set_name?: InputMaybe<Scalars['String']['input']>;
  /** The convention to create. */
  convention: ConventionInput;
  /** The ID of the organization. */
  organizationId?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of CreateConvention. */
export type CreateConventionPayload = {
  __typename: 'CreateConventionPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The convention that was created. */
  convention: Convention;
};

/** Autogenerated input type of CreateConventionStripeAccount */
export type CreateConventionStripeAccountInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
};

/** Autogenerated return type of CreateConventionStripeAccount. */
export type CreateConventionStripeAccountPayload = {
  __typename: 'CreateConventionStripeAccountPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The Stripe account for the convention. */
  stripe_account: StripeAccount;
};

/** Autogenerated input type of CreateCouponApplication */
export type CreateCouponApplicationInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The attributes for the new coupon code. */
  coupon_code: Scalars['String']['input'];
  /** The ID of the order. */
  orderId?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of CreateCouponApplication. */
export type CreateCouponApplicationPayload = {
  __typename: 'CreateCouponApplicationPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The coupon application that was created. */
  coupon_application: CouponApplication;
};

/** Autogenerated input type of CreateCoupon */
export type CreateCouponInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The coupon to create. */
  coupon: CouponInput;
};

/** Autogenerated return type of CreateCoupon. */
export type CreateCouponPayload = {
  __typename: 'CreateCouponPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The coupon that was created. */
  coupon: Coupon;
};

/** Autogenerated input type of CreateDepartment */
export type CreateDepartmentInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The department to create. */
  department: DepartmentInput;
};

/** Autogenerated return type of CreateDepartment. */
export type CreateDepartmentPayload = {
  __typename: 'CreateDepartmentPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The department that was created. */
  department: Department;
};

/** Autogenerated input type of CreateEmailRoute */
export type CreateEmailRouteInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The email route to create. */
  email_route: EmailRouteInput;
};

/** Autogenerated return type of CreateEmailRoute. */
export type CreateEmailRoutePayload = {
  __typename: 'CreateEmailRoutePayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The email route that was created. */
  email_route: EmailRoute;
};

/** Autogenerated input type of CreateEventCategory */
export type CreateEventCategoryInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The event category to create. */
  event_category: EventCategoryInput;
};

/** Autogenerated return type of CreateEventCategory. */
export type CreateEventCategoryPayload = {
  __typename: 'CreateEventCategoryPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The event category that was created. */
  event_category: EventCategory;
};

/** Autogenerated input type of CreateEvent */
export type CreateEventInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The event attributes */
  event: EventInput;
  /** Signed blob IDs for images to attach to this event */
  signedImageBlobIds?: InputMaybe<Array<Scalars['ID']['input']>>;
};

/** Autogenerated return type of CreateEvent. */
export type CreateEventPayload = {
  __typename: 'CreateEventPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The newly-created event */
  event: Event;
};

/** Autogenerated input type of CreateEventProposal */
export type CreateEventProposalInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of an existing event proposal to copy compatible form values from */
  cloneEventProposalId?: InputMaybe<Scalars['ID']['input']>;
  /** The ID of the event category the new proposal belongs to */
  eventCategoryId?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of CreateEventProposal. */
export type CreateEventProposalPayload = {
  __typename: 'CreateEventProposalPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The newly-created event proposal */
  event_proposal: EventProposal;
};

/** Autogenerated input type of CreateFillerEvent */
export type CreateFillerEventInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The event attributes */
  event: EventInput;
  /** The initial run to create for this event */
  run?: InputMaybe<RunInput>;
  /** Signed blob IDs for images to attach to this event */
  signedImageBlobIds?: InputMaybe<Array<Scalars['ID']['input']>>;
};

/** Autogenerated return type of CreateFillerEvent. */
export type CreateFillerEventPayload = {
  __typename: 'CreateFillerEventPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The newly-created event */
  event: Event;
};

/** Autogenerated input type of CreateForm */
export type CreateFormInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The properties for the form to create. */
  form: FormInput;
  /** The type of form to create. */
  form_type: FormType;
};

/** Autogenerated input type of CreateFormItem */
export type CreateFormItemInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the form section. */
  formSectionId?: InputMaybe<Scalars['ID']['input']>;
  /** The form item to create. */
  form_item: FormItemInput;
};

/** Autogenerated return type of CreateFormItem. */
export type CreateFormItemPayload = {
  __typename: 'CreateFormItemPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The form item that was created. */
  form_item: FormItem;
};

/** Autogenerated return type of CreateForm. */
export type CreateFormPayload = {
  __typename: 'CreateFormPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The form that has just been created. */
  form: Form;
};

/** Autogenerated input type of CreateFormSection */
export type CreateFormSectionInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the form. */
  formId?: InputMaybe<Scalars['ID']['input']>;
  /** The form section to create. */
  form_section: FormSectionInput;
};

/** Autogenerated return type of CreateFormSection. */
export type CreateFormSectionPayload = {
  __typename: 'CreateFormSectionPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The form section that was created. */
  form_section: FormSection;
};

/** Autogenerated input type of CreateFormWithJSON */
export type CreateFormWithJsonInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The form, as JSON. */
  form_json: Scalars['String']['input'];
  /** The type of form to create. */
  form_type: FormType;
};

/** Autogenerated return type of CreateFormWithJSON. */
export type CreateFormWithJsonPayload = {
  __typename: 'CreateFormWithJSONPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The form that was created. */
  form: Form;
};

/** Autogenerated input type of CreateMaximumEventProvidedTicketsOverride */
export type CreateMaximumEventProvidedTicketsOverrideInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the event. */
  eventId?: InputMaybe<Scalars['ID']['input']>;
  /** The number of tickets the event may provide. */
  override_value: Scalars['Int']['input'];
  /** The ID of the ticket type. */
  ticketTypeId?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of CreateMaximumEventProvidedTicketsOverride. */
export type CreateMaximumEventProvidedTicketsOverridePayload = {
  __typename: 'CreateMaximumEventProvidedTicketsOverridePayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The override that was created. */
  maximum_event_provided_tickets_override: MaximumEventProvidedTicketsOverride;
};

/** Autogenerated input type of CreateMultipleRuns */
export type CreateMultipleRunsInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the event. */
  eventId?: InputMaybe<Scalars['ID']['input']>;
  /** The runs to create. */
  runs: Array<RunInput>;
};

/** Autogenerated return type of CreateMultipleRuns. */
export type CreateMultipleRunsPayload = {
  __typename: 'CreateMultipleRunsPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The runs that were created. */
  runs: Array<Run>;
};

/** Autogenerated input type of CreateMySignup */
export type CreateMySignupInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** Set to true to sign up with no bucket preference */
  no_requested_bucket?: InputMaybe<Scalars['Boolean']['input']>;
  /** The bucket to request, or null for no preference */
  requestedBucketId?: InputMaybe<Scalars['ID']['input']>;
  /**
   * The bucket key to request, or null for no preference
   * @deprecated Use requestedBucketId instead
   */
  requested_bucket_key?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the run to sign up for */
  runId?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of CreateMySignup. */
export type CreateMySignupPayload = {
  __typename: 'CreateMySignupPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The signup that was created */
  signup: Signup;
};

/** Autogenerated input type of CreateOAuthApplication */
export type CreateOAuthApplicationInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** Attributes for the new OAuth2 application. */
  oauth_application: OAuthApplicationInput;
};

/** Autogenerated return type of CreateOAuthApplication. */
export type CreateOAuthApplicationPayload = {
  __typename: 'CreateOAuthApplicationPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The newly created OAuth2 application. */
  oauth_application: OAuthApplication;
  /** The plaintext client secret. Store it now; it will not be shown again. */
  secret: Scalars['String']['output'];
};

/** Autogenerated input type of CreateOrUpdateRunForEvent */
export type CreateOrUpdateRunForEventInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the event the run is for. */
  eventId?: InputMaybe<Scalars['ID']['input']>;
  /** The run attributes to create or update. */
  run: RunInput;
};

/** Autogenerated return type of CreateOrUpdateRunForEvent. */
export type CreateOrUpdateRunForEventPayload = {
  __typename: 'CreateOrUpdateRunForEventPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The created or updated run. */
  run: Run;
};

/** Autogenerated input type of CreateOrderEntry */
export type CreateOrderEntryInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the order. */
  orderId?: InputMaybe<Scalars['ID']['input']>;
  /** The order entry to create. */
  order_entry: OrderEntryInput;
};

/** Autogenerated return type of CreateOrderEntry. */
export type CreateOrderEntryPayload = {
  __typename: 'CreateOrderEntryPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The order entry that was created. */
  order_entry: OrderEntry;
};

/** Autogenerated input type of CreateOrder */
export type CreateOrderInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The order to create. */
  order: OrderInput;
  /** The entries in the order. */
  order_entries?: InputMaybe<Array<OrderEntryInput>>;
  /** The status to give the order. */
  status: OrderStatus;
  /** The ID of the user profile placing the order. */
  userConProfileId?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of CreateOrder. */
export type CreateOrderPayload = {
  __typename: 'CreateOrderPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The order that was created. */
  order: Order;
};

/** Autogenerated input type of CreateOrganizationRole */
export type CreateOrganizationRoleInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the organization. */
  organizationId?: InputMaybe<Scalars['ID']['input']>;
  /** The organization role to create. */
  organization_role: OrganizationRoleInput;
  /** The permissions to set. */
  permissions: Array<PermissionInput>;
  /** The IDs of the users. */
  userIds?: InputMaybe<Array<Scalars['ID']['input']>>;
};

/** Autogenerated return type of CreateOrganizationRole. */
export type CreateOrganizationRolePayload = {
  __typename: 'CreateOrganizationRolePayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The organization role that was created. */
  organization_role: OrganizationRole;
};

/** Autogenerated input type of CreatePage */
export type CreatePageInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The page to create. */
  page: PageInput;
};

/** Autogenerated return type of CreatePage. */
export type CreatePagePayload = {
  __typename: 'CreatePagePayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The page that was created. */
  page: Page;
};

/** Autogenerated input type of CreateProduct */
export type CreateProductInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The product to create. */
  product: ProductInput;
};

/** Autogenerated return type of CreateProduct. */
export type CreateProductPayload = {
  __typename: 'CreateProductPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The product that was created. */
  product: Product;
};

/** Autogenerated input type of CreateRankedChoiceUserConstraint */
export type CreateRankedChoiceUserConstraintInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The constraint to create. */
  rankedChoiceUserConstraint: RankedChoiceUserConstraintInput;
  /** The user profile to apply this constraint to.  If not specified, will use the current user profile. */
  userConProfileId?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of CreateRankedChoiceUserConstraint. */
export type CreateRankedChoiceUserConstraintPayload = {
  __typename: 'CreateRankedChoiceUserConstraintPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The RankedChoiceUserConstraint that has just been created. */
  ranked_choice_user_constraint: RankedChoiceUserConstraint;
};

/** Autogenerated input type of CreateRoom */
export type CreateRoomInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The room to create. */
  room: RoomInput;
};

/** Autogenerated return type of CreateRoom. */
export type CreateRoomPayload = {
  __typename: 'CreateRoomPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The room that was created. */
  room: Room;
};

/** Autogenerated input type of CreateRun */
export type CreateRunInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the event. */
  eventId?: InputMaybe<Scalars['ID']['input']>;
  /** The run to create. */
  run: RunInput;
};

/** Autogenerated return type of CreateRun. */
export type CreateRunPayload = {
  __typename: 'CreateRunPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The run that was created. */
  run: Run;
};

/** Autogenerated input type of CreateSignupRankedChoice */
export type CreateSignupRankedChoiceInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The bucket to queue a signup ranked choice in, or null to queue a no-preference choice */
  requestedBucketId?: InputMaybe<Scalars['ID']['input']>;
  /**
   * The bucket key to queue a signup ranked choice in, or null to queue a no-preference choice
   * @deprecated Use requestedBucketId instead
   */
  requested_bucket_key?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the run to queue a signup ranked choice for */
  targetRunId?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of CreateSignupRankedChoice. */
export type CreateSignupRankedChoicePayload = {
  __typename: 'CreateSignupRankedChoicePayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The SignupRankedChoice that has been created */
  signup_ranked_choice: SignupRankedChoice;
};

/** Autogenerated input type of CreateSignupRequest */
export type CreateSignupRequestInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of an existing signup this request should replace if accepted */
  replaceSignupId?: InputMaybe<Scalars['ID']['input']>;
  /** The bucket to request, or null for no preference */
  requestedBucketId?: InputMaybe<Scalars['ID']['input']>;
  /**
   * The bucket key to request, or null for no preference
   * @deprecated Use requestedBucketId instead
   */
  requested_bucket_key?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the run to request a signup for */
  targetRunId?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of CreateSignupRequest. */
export type CreateSignupRequestPayload = {
  __typename: 'CreateSignupRequestPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The signup request that was created */
  signup_request: SignupRequest;
};

/** Autogenerated input type of CreateSignupRound */
export type CreateSignupRoundInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the Convention to create a SignupRound in */
  conventionId: Scalars['ID']['input'];
  /** The data for the SignupRound to create */
  signupRound?: InputMaybe<SignupRoundInput>;
};

/** Autogenerated return type of CreateSignupRound. */
export type CreateSignupRoundPayload = {
  __typename: 'CreateSignupRoundPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The SignupRound that has been created */
  signup_round: SignupRound;
};

/** Autogenerated input type of CreateStaffPosition */
export type CreateStaffPositionInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The staff position to create. */
  staff_position: StaffPositionInput;
};

/** Autogenerated return type of CreateStaffPosition. */
export type CreateStaffPositionPayload = {
  __typename: 'CreateStaffPositionPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The staff position that was created. */
  staff_position: StaffPosition;
};

/** Autogenerated input type of CreateTeamMember */
export type CreateTeamMemberInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the event. */
  eventId?: InputMaybe<Scalars['ID']['input']>;
  /** The ID of a ticket type to provide to the team member, if any. */
  provideTicketTypeId?: InputMaybe<Scalars['ID']['input']>;
  /** The team member to create. */
  team_member: TeamMemberInput;
  /** The ID of the user profile to make a team member. */
  userConProfileId?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of CreateTeamMember. */
export type CreateTeamMemberPayload = {
  __typename: 'CreateTeamMemberPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** Signups that were converted when the ticket was provided. */
  converted_signups: Array<Signup>;
  /** The outcomes of any signups that were moved. */
  move_results: Array<SignupMoveResult>;
  /** The team member that was created. */
  team_member: TeamMember;
  /** The ticket provided to the team member, if any. */
  ticket?: Maybe<Ticket>;
};

/** Autogenerated input type of CreateTicket */
export type CreateTicketInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ticket to create. */
  ticket: TicketInput;
  /** The ID of the user profile to create a ticket for. */
  userConProfileId?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of CreateTicket. */
export type CreateTicketPayload = {
  __typename: 'CreateTicketPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The ticket that was created. */
  ticket: Ticket;
};

/** Autogenerated input type of CreateTicketType */
export type CreateTicketTypeInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the event. */
  eventId?: InputMaybe<Scalars['ID']['input']>;
  /** The ticket type to create. */
  ticket_type: TicketTypeInput;
};

/** Autogenerated return type of CreateTicketType. */
export type CreateTicketTypePayload = {
  __typename: 'CreateTicketTypePayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The ticket type that was created. */
  ticket_type: TicketType;
};

/** Autogenerated input type of CreateUserActivityAlert */
export type CreateUserActivityAlertInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The notification destinations to set. */
  notification_destinations: Array<NotificationDestinationInput>;
  /** The user activity alert to create. */
  user_activity_alert: UserActivityAlertInput;
};

/** Autogenerated return type of CreateUserActivityAlert. */
export type CreateUserActivityAlertPayload = {
  __typename: 'CreateUserActivityAlertPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The user activity alert that was created. */
  user_activity_alert: UserActivityAlert;
};

/** Autogenerated input type of CreateUserConProfile */
export type CreateUserConProfileInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the user to add as an attendee */
  userId?: InputMaybe<Scalars['ID']['input']>;
  /** The details for the new profile */
  user_con_profile: UserConProfileInput;
};

/** Autogenerated return type of CreateUserConProfile. */
export type CreateUserConProfilePayload = {
  __typename: 'CreateUserConProfilePayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The user profile that was created */
  user_con_profile: UserConProfile;
};

/** Autogenerated input type of CreateUserSignup */
export type CreateUserSignupInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** Set to true to sign up with no bucket preference */
  no_requested_bucket?: InputMaybe<Scalars['Boolean']['input']>;
  /** The bucket to request, or null for no preference */
  requestedBucketId?: InputMaybe<Scalars['ID']['input']>;
  /**
   * The bucket key to request, or null for no preference
   * @deprecated Use requestedBucketId instead
   */
  requested_bucket_key?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the run to sign up for */
  runId?: InputMaybe<Scalars['ID']['input']>;
  /** Set to true to skip sending the signup confirmation notification */
  suppress_confirmation?: InputMaybe<Scalars['Boolean']['input']>;
  /** Set to true to skip sending team member notifications for this signup */
  suppress_notifications?: InputMaybe<Scalars['Boolean']['input']>;
  /** The ID of the user con profile to sign up */
  userConProfileId?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of CreateUserSignup. */
export type CreateUserSignupPayload = {
  __typename: 'CreateUserSignupPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The signup that was created */
  signup: Signup;
};

/** Autogenerated input type of DeleteCmsContentGroup */
export type DeleteCmsContentGroupInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the CMS content group to delete. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of DeleteCmsContentGroup. */
export type DeleteCmsContentGroupPayload = {
  __typename: 'DeleteCmsContentGroupPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The cms content group that was deleted. */
  cms_content_group: CmsContentGroup;
};

/** Autogenerated input type of DeleteCmsFile */
export type DeleteCmsFileInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the CMS file to delete. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of DeleteCmsFile. */
export type DeleteCmsFilePayload = {
  __typename: 'DeleteCmsFilePayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The cms file that was deleted. */
  cms_file: CmsFile;
};

/** Autogenerated input type of DeleteCmsGraphqlQuery */
export type DeleteCmsGraphqlQueryInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the CMS graphql query to delete. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of DeleteCmsGraphqlQuery. */
export type DeleteCmsGraphqlQueryPayload = {
  __typename: 'DeleteCmsGraphqlQueryPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The root query, for refetching data after this change. */
  query: CmsGraphqlQuery;
};

/** Autogenerated input type of DeleteCmsLayout */
export type DeleteCmsLayoutInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the CMS layout to delete. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of DeleteCmsLayout. */
export type DeleteCmsLayoutPayload = {
  __typename: 'DeleteCmsLayoutPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The cms layout that was deleted. */
  cms_layout: CmsLayout;
};

/** Autogenerated input type of DeleteCmsNavigationItem */
export type DeleteCmsNavigationItemInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the CMS navigation item to delete. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of DeleteCmsNavigationItem. */
export type DeleteCmsNavigationItemPayload = {
  __typename: 'DeleteCmsNavigationItemPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The cms navigation item that was deleted. */
  cms_navigation_item: CmsNavigationItem;
};

/** Autogenerated input type of DeleteCmsPartial */
export type DeleteCmsPartialInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the CMS partial to delete. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of DeleteCmsPartial. */
export type DeleteCmsPartialPayload = {
  __typename: 'DeleteCmsPartialPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The cms partial that was deleted. */
  cms_partial: CmsPartial;
};

/** Autogenerated input type of DeleteCmsVariable */
export type DeleteCmsVariableInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The key of the CMS variable to delete. */
  key: Scalars['String']['input'];
};

/** Autogenerated return type of DeleteCmsVariable. */
export type DeleteCmsVariablePayload = {
  __typename: 'DeleteCmsVariablePayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The cms variable that was deleted. */
  cms_variable: CmsVariable;
};

/** Autogenerated input type of DeleteCouponApplication */
export type DeleteCouponApplicationInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the coupon application to delete. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of DeleteCouponApplication. */
export type DeleteCouponApplicationPayload = {
  __typename: 'DeleteCouponApplicationPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The coupon application that was deleted. */
  coupon_application: CouponApplication;
};

/** Autogenerated input type of DeleteCoupon */
export type DeleteCouponInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the coupon to delete. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of DeleteCoupon. */
export type DeleteCouponPayload = {
  __typename: 'DeleteCouponPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The coupon that was deleted. */
  coupon: Coupon;
};

/** Autogenerated input type of DeleteDepartment */
export type DeleteDepartmentInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the department to delete. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of DeleteDepartment. */
export type DeleteDepartmentPayload = {
  __typename: 'DeleteDepartmentPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The department that was deleted. */
  department: Department;
};

/** Autogenerated input type of DeleteEmailRoute */
export type DeleteEmailRouteInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the email route to delete. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of DeleteEmailRoute. */
export type DeleteEmailRoutePayload = {
  __typename: 'DeleteEmailRoutePayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The email route that was deleted. */
  email_route: EmailRoute;
};

/** Autogenerated input type of DeleteEventCategory */
export type DeleteEventCategoryInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the event category to delete. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of DeleteEventCategory. */
export type DeleteEventCategoryPayload = {
  __typename: 'DeleteEventCategoryPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The event category that was deleted. */
  event_category: EventCategory;
};

/** Autogenerated input type of DeleteEventProposal */
export type DeleteEventProposalInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the event proposal to delete. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of DeleteEventProposal. */
export type DeleteEventProposalPayload = {
  __typename: 'DeleteEventProposalPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The event proposal that was deleted. */
  event_proposal: EventProposal;
};

/** Autogenerated input type of DeleteForm */
export type DeleteFormInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the form to delete. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated input type of DeleteFormItem */
export type DeleteFormItemInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the form item to delete. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of DeleteFormItem. */
export type DeleteFormItemPayload = {
  __typename: 'DeleteFormItemPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
};

/** Autogenerated return type of DeleteForm. */
export type DeleteFormPayload = {
  __typename: 'DeleteFormPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The form that was deleted. */
  form: Form;
};

/** Autogenerated input type of DeleteFormSection */
export type DeleteFormSectionInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the form section to delete. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of DeleteFormSection. */
export type DeleteFormSectionPayload = {
  __typename: 'DeleteFormSectionPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
};

/** Autogenerated input type of DeleteMaximumEventProvidedTicketsOverride */
export type DeleteMaximumEventProvidedTicketsOverrideInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the maximum event provided tickets override to delete. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of DeleteMaximumEventProvidedTicketsOverride. */
export type DeleteMaximumEventProvidedTicketsOverridePayload = {
  __typename: 'DeleteMaximumEventProvidedTicketsOverridePayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The override that was deleted. */
  maximum_event_provided_tickets_override: MaximumEventProvidedTicketsOverride;
};

/** Autogenerated input type of DeleteOAuthApplication */
export type DeleteOAuthApplicationInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the OAuth2 application to delete. */
  id: Scalars['ID']['input'];
};

/** Autogenerated return type of DeleteOAuthApplication. */
export type DeleteOAuthApplicationPayload = {
  __typename: 'DeleteOAuthApplicationPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The deleted OAuth2 application. */
  oauth_application: OAuthApplication;
};

/** Autogenerated input type of DeleteOrderEntry */
export type DeleteOrderEntryInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the order entry to delete. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of DeleteOrderEntry. */
export type DeleteOrderEntryPayload = {
  __typename: 'DeleteOrderEntryPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The order entry that was deleted. */
  order_entry: OrderEntry;
};

/** Autogenerated input type of DeleteOrganizationRole */
export type DeleteOrganizationRoleInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the organization role to delete. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of DeleteOrganizationRole. */
export type DeleteOrganizationRolePayload = {
  __typename: 'DeleteOrganizationRolePayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
};

/** Autogenerated input type of DeletePage */
export type DeletePageInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the page to delete. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of DeletePage. */
export type DeletePagePayload = {
  __typename: 'DeletePagePayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The page that was deleted. */
  page: Page;
};

/** Autogenerated input type of DeleteProduct */
export type DeleteProductInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the product to delete. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of DeleteProduct. */
export type DeleteProductPayload = {
  __typename: 'DeleteProductPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The product that was deleted. */
  product: Product;
};

/** Autogenerated input type of DeleteRankedChoiceUserConstraint */
export type DeleteRankedChoiceUserConstraintInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the constraint to delete. */
  id: Scalars['ID']['input'];
};

/** Autogenerated return type of DeleteRankedChoiceUserConstraint. */
export type DeleteRankedChoiceUserConstraintPayload = {
  __typename: 'DeleteRankedChoiceUserConstraintPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The constraint that has just been deleted. */
  ranked_choice_user_constraint: RankedChoiceUserConstraint;
};

/** Autogenerated input type of DeleteRoom */
export type DeleteRoomInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the room to delete. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of DeleteRoom. */
export type DeleteRoomPayload = {
  __typename: 'DeleteRoomPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The room that was deleted. */
  room: Room;
};

/** Autogenerated input type of DeleteRun */
export type DeleteRunInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the run to delete. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of DeleteRun. */
export type DeleteRunPayload = {
  __typename: 'DeleteRunPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The run that was deleted. */
  run: Run;
};

/** Autogenerated input type of DeleteSignupRankedChoice */
export type DeleteSignupRankedChoiceInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the SignupRankedChoice to delete */
  id: Scalars['ID']['input'];
};

/** Autogenerated return type of DeleteSignupRankedChoice. */
export type DeleteSignupRankedChoicePayload = {
  __typename: 'DeleteSignupRankedChoicePayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The SignupRankedChoice that has been deleted */
  signup_ranked_choice: SignupRankedChoice;
};

/** Autogenerated input type of DeleteSignupRound */
export type DeleteSignupRoundInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the SignupRound to delete */
  id: Scalars['ID']['input'];
};

/** Autogenerated return type of DeleteSignupRound. */
export type DeleteSignupRoundPayload = {
  __typename: 'DeleteSignupRoundPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The SignupRound that has been deleted */
  signup_round: SignupRound;
};

/** Autogenerated input type of DeleteStaffPosition */
export type DeleteStaffPositionInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the staff position to delete. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of DeleteStaffPosition. */
export type DeleteStaffPositionPayload = {
  __typename: 'DeleteStaffPositionPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The staff position that was deleted. */
  staff_position: StaffPosition;
};

/** Autogenerated input type of DeleteTeamMember */
export type DeleteTeamMemberInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the team member to delete. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of DeleteTeamMember. */
export type DeleteTeamMemberPayload = {
  __typename: 'DeleteTeamMemberPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The team member that was deleted. */
  team_member: TeamMember;
};

/** Autogenerated input type of DeleteTicket */
export type DeleteTicketInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the ticket to delete. */
  id?: InputMaybe<Scalars['ID']['input']>;
  /** If true, refund payment for this. */
  refund?: InputMaybe<Scalars['Boolean']['input']>;
};

/** Autogenerated return type of DeleteTicket. */
export type DeleteTicketPayload = {
  __typename: 'DeleteTicketPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The ticket that was deleted. */
  ticket: Ticket;
};

/** Autogenerated input type of DeleteTicketType */
export type DeleteTicketTypeInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the ticket type to delete. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of DeleteTicketType. */
export type DeleteTicketTypePayload = {
  __typename: 'DeleteTicketTypePayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The ticket type that was deleted. */
  ticket_type: TicketType;
};

/** Autogenerated input type of DeleteUserActivityAlert */
export type DeleteUserActivityAlertInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the user activity alert to delete. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of DeleteUserActivityAlert. */
export type DeleteUserActivityAlertPayload = {
  __typename: 'DeleteUserActivityAlertPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The user activity alert that was deleted. */
  user_activity_alert: UserActivityAlert;
};

/** Autogenerated input type of DeleteUserConProfile */
export type DeleteUserConProfileInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the user con profile to delete. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of DeleteUserConProfile. */
export type DeleteUserConProfilePayload = {
  __typename: 'DeleteUserConProfilePayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The user con profile that was deleted. */
  user_con_profile: UserConProfile;
};

/** A group of event categories in a convention */
export type Department = {
  __typename: 'Department';
  /** The event categories in this department */
  event_categories: Array<EventCategory>;
  /** The ID of this department */
  id: Scalars['ID']['output'];
  /** The name of this department */
  name: Scalars['String']['output'];
  /** The text describing this department to people proposing events */
  proposal_description?: Maybe<Scalars['String']['output']>;
};

export type DepartmentInput = {
  name?: InputMaybe<Scalars['String']['input']>;
  proposal_description?: InputMaybe<Scalars['String']['input']>;
};

/** Autogenerated input type of DropEvent */
export type DropEventInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the drop event to use. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of DropEvent. */
export type DropEventPayload = {
  __typename: 'DropEventPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The event that this mutation affected. */
  event: Event;
};

export enum EmailMode {
  /** Forward received emails to staff positions as configured */
  Forward = 'forward',
  /** Forward all received staff emails to catch-all staff position */
  StaffEmailsToCatchAll = 'staff_emails_to_catch_all'
}

export type EmailRoute = {
  __typename: 'EmailRoute';
  forward_addresses?: Maybe<Array<Scalars['String']['output']>>;
  id: Scalars['ID']['output'];
  receiver_address: Scalars['String']['output'];
};

export type EmailRouteFiltersInput = {
  forward_addresses?: InputMaybe<Scalars['String']['input']>;
  receiver_address?: InputMaybe<Scalars['String']['input']>;
};

export type EmailRouteInput = {
  forward_addresses?: InputMaybe<Array<Scalars['String']['input']>>;
  receiver_address?: InputMaybe<Scalars['String']['input']>;
};

/** One page of a longer list of results */
export type EmailRoutesPagination = PaginationInterface & {
  __typename: 'EmailRoutesPagination';
  /** The number of the page currently being returned in this query */
  current_page: Scalars['Int']['output'];
  /** The results on this page */
  entries: Array<EmailRoute>;
  /** The number of items per page currently being returned in this query */
  per_page: Scalars['Int']['output'];
  /** The total number of items in the paginated list (across all pages) */
  total_entries: Scalars['Int']['output'];
  /** The total number of pages in the paginated list */
  total_pages: Scalars['Int']['output'];
};

/** An event at a convention */
export type Event = {
  __typename: 'Event';
  /** Admin-only notes about this event */
  admin_notes?: Maybe<Scalars['String']['output']>;
  /**
   * Age restrictions for this event (deprecated)
   * @deprecated Has not worked correctly in a long time.  Please use form_response_attrs or form_response_attrs_json.
   */
  age_restrictions?: Maybe<Scalars['String']['output']>;
  /** The author(s) of this event */
  author?: Maybe<Scalars['String']['output']>;
  /**
   * The distinct requested_bucket_id values from active signups, pending signup requests, and active signup ranked
   * choices for this event. Used to determine which buckets require a remapping UI when editing the registration
   * policy and a bucket they're already used in is removed.
   */
  bucket_ids_with_pending_signups_or_requests: Array<Scalars['ID']['output']>;
  /**
   * The distinct requested_bucket_key values from active signups, pending signup requests, and active signup ranked
   * choices for this event. Used to determine which bucket key changes require a remapping UI when editing the
   * registration policy.
   * @deprecated Use bucket_ids_with_pending_signups_or_requests instead
   */
  bucket_keys_with_pending_signups_or_requests: Array<Scalars['String']['output']>;
  /** Whether attendees can sign up for this event at the same time as other events */
  can_play_concurrently: Scalars['Boolean']['output'];
  /** Where convention emails about this event should be sent */
  con_mail_destination?: Maybe<Scalars['String']['output']>;
  /** Content warnings for this event */
  content_warnings?: Maybe<Scalars['String']['output']>;
  /** The convention this event belongs to */
  convention: Convention;
  /** When this event was created */
  created_at?: Maybe<Scalars['Date']['output']>;
  /** The role you have when reading this response, which decides which values you can see */
  current_user_form_item_viewer_role: FormItemRole;
  /** The role you have when changing this response, which decides which values you can edit */
  current_user_form_item_writer_role: FormItemRole;
  /** The full description of this event */
  description?: Maybe<Scalars['String']['output']>;
  /** The description of this event rendered as HTML */
  description_html?: Maybe<Scalars['String']['output']>;
  /** The contact email for this event */
  email?: Maybe<Scalars['String']['output']>;
  /** The category of this event */
  event_category: EventCategory;
  /** The form used for this event */
  form?: Maybe<Form>;
  /** The values of this form response, keyed by form item identifier */
  form_response_attrs_json?: Maybe<Scalars['Json']['output']>;
  /** The values of this form response, with Markdown values rendered as HTML */
  form_response_attrs_json_with_rendered_markdown?: Maybe<Scalars['Json']['output']>;
  /** The history of changes to this event's form response */
  form_response_changes: Array<FormResponseChange>;
  /** The ID of this event */
  id: Scalars['ID']['output'];
  /** Images attached to this event */
  images: Array<ActiveStorageAttachment>;
  /** The length of this event in seconds */
  length_seconds: Scalars['Int']['output'];
  /** Overrides for the maximum number of tickets this event can provide */
  maximum_event_provided_tickets_overrides: Array<MaximumEventProvidedTicketsOverride>;
  /** The current user's rating for this event (1 or -1) */
  my_rating?: Maybe<Scalars['Int']['output']>;
  /** The organization running this event */
  organization?: Maybe<Scalars['String']['output']>;
  /** Communications to send to participants of this event */
  participant_communications?: Maybe<Scalars['String']['output']>;
  /** Whether the signup list for this event is private */
  private_signup_list?: Maybe<Scalars['Boolean']['output']>;
  /** Tickets provided by this event */
  provided_tickets: Array<Ticket>;
  /** The registration policy for this event */
  registration_policy?: Maybe<RegistrationPolicy>;
  /** A single run of this event by ID */
  run: Run;
  /** The runs of this event */
  runs: Array<Run>;
  /** A short description of this event */
  short_blurb?: Maybe<Scalars['String']['output']>;
  /** The short blurb for this event rendered as HTML */
  short_blurb_html?: Maybe<Scalars['String']['output']>;
  /** Whether this event has a limited number of slots */
  slots_limited?: Maybe<Scalars['Boolean']['output']>;
  /** The status of this event (active, dropped, etc.) */
  status?: Maybe<Scalars['String']['output']>;
  /** The team members (GMs) of this event */
  team_members: Array<TeamMember>;
  /** The ticket types associated with this event */
  ticket_types: Array<TicketType>;
  /** The title of this event */
  title?: Maybe<Scalars['String']['output']>;
  /** The total number of slots available for this event */
  total_slots?: Maybe<Scalars['Int']['output']>;
  /** The URL for more information about this event */
  url?: Maybe<Scalars['String']['output']>;
};


/** An event at a convention */
export type EventForm_Response_Attrs_JsonArgs = {
  itemIdentifiers?: InputMaybe<Array<Scalars['String']['input']>>;
};


/** An event at a convention */
export type EventForm_Response_Attrs_Json_With_Rendered_MarkdownArgs = {
  itemIdentifiers?: InputMaybe<Array<Scalars['String']['input']>>;
};


/** An event at a convention */
export type EventRunArgs = {
  id?: InputMaybe<Scalars['ID']['input']>;
};


/** An event at a convention */
export type EventRunsArgs = {
  excludeConflicts?: InputMaybe<Scalars['Boolean']['input']>;
  finish?: InputMaybe<Scalars['Date']['input']>;
  start?: InputMaybe<Scalars['Date']['input']>;
};

/** A kind of event at a convention, which determines its forms, colors and options */
export type EventCategory = {
  __typename: 'EventCategory';
  /** Whether events in this category can provide tickets to their team members */
  can_provide_tickets: Scalars['Boolean']['output'];
  /** The convention this category belongs to */
  convention: Convention;
  /** The schedule grid color for events in this category */
  default_color?: Maybe<Scalars['String']['output']>;
  /** The department that oversees this category, if any */
  department?: Maybe<Department>;
  /** The form used to edit events in this category */
  event_form: Form;
  /** The form used to propose events in this category, if proposals are allowed */
  event_proposal_form?: Maybe<Form>;
  events_paginated: EventsPagination;
  /** The schedule grid color for full runs in this category */
  full_color?: Maybe<Scalars['String']['output']>;
  /** The ID of this event category */
  id: Scalars['ID']['output'];
  /** The name of this category */
  name: Scalars['String']['output'];
  /** Whether people can propose events in this category */
  proposable: Scalars['Boolean']['output'];
  /** The text describing this category to people proposing events */
  proposal_description?: Maybe<Scalars['String']['output']>;
  /** Which scheduling interface to use for events in this category */
  scheduling_ui: SchedulingUi;
  /** The schedule grid color for runs the viewer is signed up for */
  signed_up_color?: Maybe<Scalars['String']['output']>;
  /** The plural of the team member name */
  teamMemberNamePlural: Scalars['String']['output'];
  /** What team members of these events are called, such as "GM" */
  team_member_name: Scalars['String']['output'];
};


/** A kind of event at a convention, which determines its forms, colors and options */
export type EventCategoryEvents_PaginatedArgs = {
  filters?: InputMaybe<EventFiltersInput>;
  page?: InputMaybe<Scalars['Int']['input']>;
  per_page?: InputMaybe<Scalars['Int']['input']>;
  sort?: InputMaybe<Array<SortInput>>;
};

export type EventCategoryInput = {
  can_provide_tickets?: InputMaybe<Scalars['Boolean']['input']>;
  default_color?: InputMaybe<Scalars['String']['input']>;
  departmentId?: InputMaybe<Scalars['ID']['input']>;
  eventFormId?: InputMaybe<Scalars['ID']['input']>;
  eventProposalFormId?: InputMaybe<Scalars['ID']['input']>;
  full_color?: InputMaybe<Scalars['String']['input']>;
  name?: InputMaybe<Scalars['String']['input']>;
  proposal_description?: InputMaybe<Scalars['String']['input']>;
  scheduling_ui?: InputMaybe<SchedulingUi>;
  signed_up_color?: InputMaybe<Scalars['String']['input']>;
  team_member_name?: InputMaybe<Scalars['String']['input']>;
};

export type EventFiltersInput = {
  category?: InputMaybe<Array<InputMaybe<Scalars['Int']['input']>>>;
  form_items?: InputMaybe<Scalars['JSON']['input']>;
  my_rating?: InputMaybe<Array<Scalars['Int']['input']>>;
  text_search?: InputMaybe<Scalars['String']['input']>;
  title?: InputMaybe<Scalars['String']['input']>;
  title_prefix?: InputMaybe<Scalars['String']['input']>;
};

/** Input for creating or updating an event */
export type EventInput = {
  /** Signed blob IDs for images to attach to this event */
  addImageBlobIds?: InputMaybe<Array<Scalars['ID']['input']>>;
  /** Mappings from old bucket keys to new bucket keys when changing the registration policy */
  bucket_key_mappings?: InputMaybe<Array<BucketKeyMappingInput>>;
  /** The ID of the event category for this event */
  eventCategoryId?: InputMaybe<Scalars['ID']['input']>;
  /** JSON-encoded form response attributes for this event */
  form_response_attrs_json?: InputMaybe<Scalars['String']['input']>;
  /** Signed blob IDs for images to detach from this event */
  removeImageBlobIds?: InputMaybe<Array<Scalars['ID']['input']>>;
};

/** A proposal for a new event, submitted by a convention attendee for review */
export type EventProposal = {
  __typename: 'EventProposal';
  /** Admin-only notes about this event proposal */
  admin_notes?: Maybe<Scalars['String']['output']>;
  /** The convention this event proposal belongs to */
  convention: Convention;
  /** When this event proposal was created */
  created_at: Scalars['Date']['output'];
  /** The role you have when reading this response, which decides which values you can see */
  current_user_form_item_viewer_role: FormItemRole;
  /** The role you have when changing this response, which decides which values you can edit */
  current_user_form_item_writer_role: FormItemRole;
  /** The event created from this proposal, if it was accepted */
  event?: Maybe<Event>;
  /** The category of this event proposal */
  event_category: EventCategory;
  /** The form used for this event proposal */
  form?: Maybe<Form>;
  /** The values of this form response, keyed by form item identifier */
  form_response_attrs_json?: Maybe<Scalars['Json']['output']>;
  /** The values of this form response, with Markdown values rendered as HTML */
  form_response_attrs_json_with_rendered_markdown?: Maybe<Scalars['Json']['output']>;
  /** The history of changes to this event proposal's form response */
  form_response_changes: Array<FormResponseChange>;
  /** The ID of this event proposal */
  id: Scalars['ID']['output'];
  /** Images attached to this event proposal */
  images: Array<ActiveStorageAttachment>;
  /** The proposed length of the event in seconds */
  length_seconds?: Maybe<Scalars['Int']['output']>;
  /** The convention attendee who submitted this proposal */
  owner: UserConProfile;
  /** The proposed registration policy for this event */
  registration_policy?: Maybe<RegistrationPolicy>;
  /** The status of this event proposal (draft, submitted, etc.) */
  status: Scalars['String']['output'];
  /** When this event proposal was submitted for review */
  submitted_at?: Maybe<Scalars['Date']['output']>;
  /** The proposed title of the event */
  title?: Maybe<Scalars['String']['output']>;
  /** When this event proposal was last updated */
  updated_at: Scalars['Date']['output'];
};


/** A proposal for a new event, submitted by a convention attendee for review */
export type EventProposalForm_Response_Attrs_JsonArgs = {
  itemIdentifiers?: InputMaybe<Array<Scalars['String']['input']>>;
};


/** A proposal for a new event, submitted by a convention attendee for review */
export type EventProposalForm_Response_Attrs_Json_With_Rendered_MarkdownArgs = {
  itemIdentifiers?: InputMaybe<Array<Scalars['String']['input']>>;
};

export type EventProposalFiltersInput = {
  event_category?: InputMaybe<Array<InputMaybe<Scalars['Int']['input']>>>;
  owner?: InputMaybe<Scalars['String']['input']>;
  status?: InputMaybe<Array<InputMaybe<Scalars['String']['input']>>>;
  title?: InputMaybe<Scalars['String']['input']>;
};

export type EventProposalInput = {
  addImageBlobIds?: InputMaybe<Array<Scalars['ID']['input']>>;
  form_response_attrs_json?: InputMaybe<Scalars['String']['input']>;
  removeImageBlobIds?: InputMaybe<Array<Scalars['ID']['input']>>;
};

/** One page of a longer list of results */
export type EventProposalsPagination = PaginationInterface & {
  __typename: 'EventProposalsPagination';
  /** The number of the page currently being returned in this query */
  current_page: Scalars['Int']['output'];
  /** The results on this page */
  entries: Array<EventProposal>;
  /** The number of items per page currently being returned in this query */
  per_page: Scalars['Int']['output'];
  /** The total number of items in the paginated list (across all pages) */
  total_entries: Scalars['Int']['output'];
  /** The total number of pages in the paginated list */
  total_pages: Scalars['Int']['output'];
};

/** The tickets provided by one event */
export type EventProvidedTicketList = {
  __typename: 'EventProvidedTicketList';
  /** The event that provided the tickets */
  provided_by_event: Event;
  /** The tickets it provided */
  tickets: Array<Ticket>;
};

/** An event with how many of its signups were each choice */
export type EventWithChoiceCounts = {
  __typename: 'EventWithChoiceCounts';
  /** The counts of signups by choice and state */
  choice_counts: Array<ChoiceCount>;
  /** The event */
  event: Event;
};

/** One page of a longer list of results */
export type EventsPagination = PaginationInterface & {
  __typename: 'EventsPagination';
  /** The number of the page currently being returned in this query */
  current_page: Scalars['Int']['output'];
  /** The results on this page */
  entries: Array<Event>;
  /** The number of items per page currently being returned in this query */
  per_page: Scalars['Int']['output'];
  /** The total number of items in the paginated list (across all pages) */
  total_entries: Scalars['Int']['output'];
  /** The total number of pages in the paginated list */
  total_pages: Scalars['Int']['output'];
};

/** Autogenerated input type of ForceConfirmSignup */
export type ForceConfirmSignupInput = {
  /** The bucket to confirm the signup into */
  bucketId?: InputMaybe<Scalars['ID']['input']>;
  /**
   * The bucket key to confirm the signup into
   * @deprecated Use bucketId instead
   */
  bucket_key?: InputMaybe<Scalars['String']['input']>;
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the signup to confirm */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of ForceConfirmSignup. */
export type ForceConfirmSignupPayload = {
  __typename: 'ForceConfirmSignupPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The signup that was confirmed */
  signup: Signup;
};

/** A configurable form, such as an event or user profile form */
export type Form = {
  __typename: 'Form';
  /** The event categories that use this as their event form */
  event_categories: Array<EventCategory>;
  /** The whole form definition as JSON, for exporting */
  export_json: Scalars['Json']['output'];
  /** A single section of this form by ID */
  form_section: FormSection;
  /** The sections of this form */
  form_sections: Array<FormSection>;
  /** What this form is used for */
  form_type: FormType;
  /** The ID of this form */
  id: Scalars['ID']['output'];
  /** The event categories that use this as their proposal form */
  proposal_event_categories: Array<EventCategory>;
  /** The title of this form */
  title: Scalars['String']['output'];
  /** The conventions that use this as their user profile form */
  user_con_profile_conventions: Array<Convention>;
};


/** A configurable form, such as an event or user profile form */
export type FormForm_SectionArgs = {
  id: Scalars['ID']['input'];
};

export type FormInput = {
  title?: InputMaybe<Scalars['String']['input']>;
};

/** A single question or block of content on a form */
export type FormItem = {
  __typename: 'FormItem';
  /** An explanation of this item shown to form editors */
  admin_description?: Maybe<Scalars['String']['output']>;
  /** The value this item starts with */
  default_value?: Maybe<Scalars['Json']['output']>;
  /** The other places this item's value is made available */
  expose_in?: Maybe<Array<FormItemExposeIn>>;
  /** The form section containing this item */
  form_section: FormSection;
  /** The ID of this form item */
  id: Scalars['ID']['output'];
  /** The name this item's value is stored under in form responses */
  identifier?: Maybe<Scalars['String']['output']>;
  /** The kind of input or content this item is */
  item_type: Scalars['String']['output'];
  /** Where this item appears within its section */
  position: Scalars['Int']['output'];
  /** The settings specific to this item type */
  properties: Scalars['Json']['output'];
  /** An explanation of this item shown to people filling out the form */
  public_description?: Maybe<Scalars['String']['output']>;
  /** The item's settings, with any Markdown rendered as HTML */
  rendered_properties: Scalars['Json']['output'];
  /** The role someone needs to see this item's value */
  visibility: FormItemRole;
  /** The role someone needs to change this item's value */
  writeability: FormItemRole;
};

export enum FormItemExposeIn {
  EventCatalog = 'event_catalog',
  SchedulePopup = 'schedule_popup'
}

export type FormItemInput = {
  admin_description?: InputMaybe<Scalars['String']['input']>;
  default_value?: InputMaybe<Scalars['Json']['input']>;
  expose_in?: InputMaybe<Array<FormItemExposeIn>>;
  identifier?: InputMaybe<Scalars['String']['input']>;
  item_type?: InputMaybe<Scalars['String']['input']>;
  properties?: InputMaybe<Scalars['Json']['input']>;
  public_description?: InputMaybe<Scalars['String']['input']>;
  visibility?: InputMaybe<FormItemRole>;
  writeability?: InputMaybe<FormItemRole>;
};

export enum FormItemRole {
  Admin = 'admin',
  AllProfilesBasicAccess = 'all_profiles_basic_access',
  ConfirmedAttendee = 'confirmed_attendee',
  Normal = 'normal',
  TeamMember = 'team_member'
}

/** A recorded change to one field of a form response */
export type FormResponseChange = {
  __typename: 'FormResponseChange';
  /** Whether this change has been through compaction, which merges nearby edits */
  compacted: Scalars['Boolean']['output'];
  /** When this change was made */
  created_at: Scalars['Date']['output'];
  /** The identifier of the form item that changed */
  field_identifier: Scalars['String']['output'];
  /** The value after the change */
  new_value?: Maybe<Scalars['Json']['output']>;
  /** When notifications about this change were sent, if they have been */
  notified_at?: Maybe<Scalars['Date']['output']>;
  /** The value before the change */
  previous_value?: Maybe<Scalars['Json']['output']>;
  /** When this change record was last updated */
  updated_at: Scalars['Date']['output'];
  /** The person who made the change */
  user_con_profile: UserConProfile;
};

/** A titled group of items on a form */
export type FormSection = {
  __typename: 'FormSection';
  /** The form containing this section */
  form: Form;
  /** The items in this section */
  form_items: Array<FormItem>;
  /** The ID of this form section */
  id: Scalars['ID']['output'];
  /** Where this section appears within its form */
  position: Scalars['Int']['output'];
  /**
   * Given a FormItemInput, returns a preview version of that form item within this section. This
   * does not actually save the form item. This is mostly useful because of the
   * `rendered_properties` field inside FormItem, which lets clients retrieve
   * a rendered HTML version of the Liquid-enabled properties of the form item.
   */
  preview_form_item: FormItem;
  /** The title of this section */
  title?: Maybe<Scalars['String']['output']>;
};


/** A titled group of items on a form */
export type FormSectionPreview_Form_ItemArgs = {
  formItem: FormItemInput;
};

export type FormSectionInput = {
  title?: InputMaybe<Scalars['String']['input']>;
};

export enum FormType {
  /** Event form */
  Event = 'event',
  /** Event proposal form */
  EventProposal = 'event_proposal',
  /** User profile form */
  UserConProfile = 'user_con_profile'
}

/** Autogenerated input type of FreezeBucketAssignments */
export type FreezeBucketAssignmentsInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the event to freeze bucket assignments for. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of FreezeBucketAssignments. */
export type FreezeBucketAssignmentsPayload = {
  __typename: 'FreezeBucketAssignmentsPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The event after freeing bucket assignments. */
  event: Event;
};

/** A count of signups sharing the same state, bucket, counted-ness, and team-member status */
export type GroupedSignupCount = {
  __typename: 'GroupedSignupCount';
  /** The bucket these signups are in */
  bucket?: Maybe<RegistrationPolicyBucket>;
  /**
   * The key of the bucket these signups are in
   * @deprecated Use bucket instead
   */
  bucket_key?: Maybe<Scalars['String']['output']>;
  /** The number of signups in this group */
  count: Scalars['Int']['output'];
  /** Whether these signups count towards totals */
  counted: Scalars['Boolean']['output'];
  /** The bucket these signups requested */
  requested_bucket?: Maybe<RegistrationPolicyBucket>;
  /**
   * The key of the bucket these signups requested
   * @deprecated Use requestedBucket instead
   */
  requested_bucket_key?: Maybe<Scalars['String']['output']>;
  /** The state these signups are in */
  state: SignupState;
  /** Whether these signups belong to event team members */
  team_member: Scalars['Boolean']['output'];
};

export type LiquidAssign = {
  __typename: 'LiquidAssign';
  cms_variable_value_json?: Maybe<Scalars['String']['output']>;
  drop_class_name: Scalars['String']['output'];
  name: Scalars['String']['output'];
};

/** Mailing lists that convention staff can use to contact groups of people at this convention. */
export type MailingLists = {
  __typename: 'MailingLists';
  /** The owners of event proposals that have been submitted and not rejected or withdrawn. */
  event_proposers: MailingListsResult;
  /**
   * The team members of active events, or the event's own email address for events that have one set as their
   * convention mail destination.
   */
  team_members: MailingListsResult;
  /** Everyone in this convention who has a ticket. */
  ticketed_attendees: MailingListsResult;
  /** People who are eligible to have a bio but haven't written one yet. */
  users_with_pending_bio: MailingListsResult;
  /** For each run that has waitlisted signups, the people who are on its waitlist. */
  waitlists: Array<MailingListsWaitlistsResult>;
  /**
   * Ticketed attendees who have opted in to "who's free" emails and aren't signed up for anything during the given
   * time span.
   */
  whos_free: MailingListsResult;
};


/** Mailing lists that convention staff can use to contact groups of people at this convention. */
export type MailingListsTeam_MembersArgs = {
  eventCategoryIds?: InputMaybe<Array<Scalars['ID']['input']>>;
};


/** Mailing lists that convention staff can use to contact groups of people at this convention. */
export type MailingListsWhos_FreeArgs = {
  finish: Scalars['Date']['input'];
  start: Scalars['Date']['input'];
};

export type MailingListsResult = {
  __typename: 'MailingListsResult';
  emails: Array<ContactEmail>;
  metadata_fields: Array<Scalars['String']['output']>;
};

export type MailingListsWaitlistsResult = {
  __typename: 'MailingListsWaitlistsResult';
  emails: Array<ContactEmail>;
  metadata_fields: Array<Scalars['String']['output']>;
  run: Run;
};

/** Autogenerated input type of MarkOrderPaid */
export type MarkOrderPaidInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the mark order paid to use. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of MarkOrderPaid. */
export type MarkOrderPaidPayload = {
  __typename: 'MarkOrderPaidPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The order that this mutation affected. */
  order: Order;
};

/** An event-specific limit on how many tickets of a type the event can provide */
export type MaximumEventProvidedTicketsOverride = {
  __typename: 'MaximumEventProvidedTicketsOverride';
  /** The event this limit applies to */
  event: Event;
  /** The ID of this override */
  id: Scalars['ID']['output'];
  /** The number of tickets the event can provide */
  override_value: Scalars['Int']['output'];
  /** The kind of ticket this limit applies to */
  ticket_type: TicketType;
};

/** Autogenerated input type of MergeUsers */
export type MergeUsersInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The user IDs to merge. */
  userIds?: InputMaybe<Array<Scalars['ID']['input']>>;
  /** For each convention, the user profile whose information is kept. */
  winningUserConProfiles: Array<WinningUserConProfileInput>;
  /** The ID of the user whose information is kept for conflicting fields. */
  winningUserId?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of MergeUsers. */
export type MergeUsersPayload = {
  __typename: 'MergeUsersPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The user the others were merged into. */
  user: User;
};

/** An amount of money in a particular currency */
export type Money = {
  __typename: 'Money';
  /** The ISO code of the currency */
  currency_code: Scalars['String']['output'];
  /** The amount in the currency's smallest unit, such as cents */
  fractional: Scalars['Int']['output'];
};

export type MoneyInput = {
  currency_code: Scalars['String']['input'];
  fractional: Scalars['Int']['input'];
};

/** Autogenerated input type of MoveFormItem */
export type MoveFormItemInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The position to move the item to. */
  destination_index?: InputMaybe<Scalars['Int']['input']>;
  /** The ID of the form section. */
  formSectionId?: InputMaybe<Scalars['ID']['input']>;
  /** The ID of the form item to move. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of MoveFormItem. */
export type MoveFormItemPayload = {
  __typename: 'MoveFormItemPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The form item that was moved. */
  form_item: FormItem;
  /** The form section that was moved. */
  form_section: FormSection;
};

/** Autogenerated input type of MoveFormSection */
export type MoveFormSectionInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The position to move the item to. */
  destination_index: Scalars['Int']['input'];
  /** The ID of the form section to move. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of MoveFormSection. */
export type MoveFormSectionPayload = {
  __typename: 'MoveFormSectionPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The form that was moved. */
  form: Form;
  /** The form section that was moved. */
  form_section: FormSection;
};

export type Mutation = {
  __typename: 'Mutation';
  /** Accept clickwrap agreement. */
  acceptClickwrapAgreement: AcceptClickwrapAgreementPayload;
  /** Accept signup request. */
  acceptSignupRequest: AcceptSignupRequestPayload;
  /** Adds an order entry to the current user's pending order, creating one if necessary. */
  addOrderEntryToCurrentPendingOrder: AddOrderEntryToCurrentPendingOrderPayload;
  /** Attach image to event. */
  attachImageToEvent: AttachImageToEventPayload;
  /** Attach image to event proposal. */
  attachImageToEventProposal: AttachImageToEventProposalPayload;
  /** Cancel order. */
  cancelOrder: CancelOrderPayload;
  /** Convert ticket to event provided. */
  convertTicketToEventProvided: ConvertTicketToEventProvidedPayload;
  /** Create a new CMS content group. */
  createCmsContentGroup: CreateCmsContentGroupPayload;
  /** Create a new CMS file. */
  createCmsFile: CreateCmsFilePayload;
  /** Create a new CMS graphql query. */
  createCmsGraphqlQuery: CreateCmsGraphqlQueryPayload;
  /** Create a new CMS layout. */
  createCmsLayout: CreateCmsLayoutPayload;
  /** Create a new CMS navigation item. */
  createCmsNavigationItem: CreateCmsNavigationItemPayload;
  /** Creates a new CMS partial */
  createCmsPartial: CreateCmsPartialPayload;
  /** Create a new convention. */
  createConvention: CreateConventionPayload;
  /** Create a new convention stripe account. */
  createConventionStripeAccount: CreateConventionStripeAccountPayload;
  /** Create a new coupon. */
  createCoupon: CreateCouponPayload;
  /** Create a new coupon application. */
  createCouponApplication: CreateCouponApplicationPayload;
  /** Create a new department. */
  createDepartment: CreateDepartmentPayload;
  /** Create a new email route. */
  createEmailRoute: CreateEmailRoutePayload;
  /** Create a new event */
  createEvent: CreateEventPayload;
  /** Create a new event category. */
  createEventCategory: CreateEventCategoryPayload;
  /** Create a new event proposal, optionally cloning form values from an existing one */
  createEventProposal: CreateEventProposalPayload;
  /** Create a new filler event (a single-run event with no signup process, e.g. an ongoing activity) */
  createFillerEvent: CreateFillerEventPayload;
  /** Create a new form in a convention. */
  createForm: CreateFormPayload;
  /** Create a new form item. */
  createFormItem: CreateFormItemPayload;
  /** Create a new form section. */
  createFormSection: CreateFormSectionPayload;
  /** Create a new form. */
  createFormWithJSON: CreateFormWithJsonPayload;
  /** Create a new maximum event provided tickets override. */
  createMaximumEventProvidedTicketsOverride: CreateMaximumEventProvidedTicketsOverridePayload;
  /** Create a new multiple runs. */
  createMultipleRuns: CreateMultipleRunsPayload;
  /** Sign the current user up for a run, as a self-service signup */
  createMySignup: CreateMySignupPayload;
  /** Creates a new OAuth2 application. Returns the plaintext secret once; it cannot be retrieved again. */
  createOAuthApplication: CreateOAuthApplicationPayload;
  /**
   * Create or update a run for an event. If a run already exists, it will be updated; otherwise, a new run will be
   * created.
   */
  createOrUpdateRunForEvent: CreateOrUpdateRunForEventPayload;
  /** Create a new order. */
  createOrder: CreateOrderPayload;
  /** Create a new order entry. */
  createOrderEntry: CreateOrderEntryPayload;
  /** Create a new organization role. */
  createOrganizationRole: CreateOrganizationRolePayload;
  /** Create a new page. */
  createPage: CreatePagePayload;
  /** Create a new product. */
  createProduct: CreateProductPayload;
  /** Create a new RankedChoiceUserConstraint */
  createRankedChoiceUserConstraint: CreateRankedChoiceUserConstraintPayload;
  /** Create a new room. */
  createRoom: CreateRoomPayload;
  /** Create a new run. */
  createRun: CreateRunPayload;
  /** Create a new SignupRankedChoice in a user's signup queue */
  createSignupRankedChoice: CreateSignupRankedChoicePayload;
  /** Create a request to sign up for a run, for the current user, in a moderated-signup convention */
  createSignupRequest: CreateSignupRequestPayload;
  /** Create a new SignupRound in a convention */
  createSignupRound: CreateSignupRoundPayload;
  /** Create a new staff position. */
  createStaffPosition: CreateStaffPositionPayload;
  /** Create a new team member. */
  createTeamMember: CreateTeamMemberPayload;
  /** Create a new ticket. */
  createTicket: CreateTicketPayload;
  /** Create a new ticket type. */
  createTicketType: CreateTicketTypePayload;
  /** Create a new user activity alert. */
  createUserActivityAlert: CreateUserActivityAlertPayload;
  /**
   * Adds an existing user to the current convention as an attendee.  The new profile is pre-filled from the user's
   * most recent profile at another convention, and any details given here take precedence.  Only users the caller can
   * see (the same ones the Add Attendee modal lists) can be added.
   */
  createUserConProfile: CreateUserConProfilePayload;
  /** Sign a user up for a run, as an admin action */
  createUserSignup: CreateUserSignupPayload;
  /** Delete a CMS content group. */
  deleteCmsContentGroup: DeleteCmsContentGroupPayload;
  /** Delete a CMS file. */
  deleteCmsFile: DeleteCmsFilePayload;
  /** Delete a CMS graphql query. */
  deleteCmsGraphqlQuery: DeleteCmsGraphqlQueryPayload;
  /** Delete a CMS layout. */
  deleteCmsLayout: DeleteCmsLayoutPayload;
  /** Delete a CMS navigation item. */
  deleteCmsNavigationItem: DeleteCmsNavigationItemPayload;
  /** Delete a CMS partial. */
  deleteCmsPartial: DeleteCmsPartialPayload;
  /** Delete a CMS variable. */
  deleteCmsVariable: DeleteCmsVariablePayload;
  /** Delete a coupon. */
  deleteCoupon: DeleteCouponPayload;
  /** Delete a coupon application. */
  deleteCouponApplication: DeleteCouponApplicationPayload;
  /** Delete a department. */
  deleteDepartment: DeleteDepartmentPayload;
  /** Delete a email route. */
  deleteEmailRoute: DeleteEmailRoutePayload;
  /** Delete a event category. */
  deleteEventCategory: DeleteEventCategoryPayload;
  /** Delete a event proposal. */
  deleteEventProposal: DeleteEventProposalPayload;
  /** Delete a form. */
  deleteForm: DeleteFormPayload;
  /** Delete a form item. */
  deleteFormItem: DeleteFormItemPayload;
  /** Delete a form section. */
  deleteFormSection: DeleteFormSectionPayload;
  /** Delete a maximum event provided tickets override. */
  deleteMaximumEventProvidedTicketsOverride: DeleteMaximumEventProvidedTicketsOverridePayload;
  /** Deletes an OAuth2 application and revokes all associated tokens. */
  deleteOAuthApplication: DeleteOAuthApplicationPayload;
  /** Delete a order entry. */
  deleteOrderEntry: DeleteOrderEntryPayload;
  /** Delete a organization role. */
  deleteOrganizationRole: DeleteOrganizationRolePayload;
  /** Delete a page. */
  deletePage: DeletePagePayload;
  /** Delete a product. */
  deleteProduct: DeleteProductPayload;
  /** Delete a RankedChoiceUserConstraint from a user's profile. */
  deleteRankedChoiceUserConstraint: DeleteRankedChoiceUserConstraintPayload;
  /** Delete a room. */
  deleteRoom: DeleteRoomPayload;
  /** Delete a run. */
  deleteRun: DeleteRunPayload;
  /** Deletes a SignupRankedChoice from a user's signup queue */
  deleteSignupRankedChoice: DeleteSignupRankedChoicePayload;
  /** Deletes a SignupRound from a convention */
  deleteSignupRound: DeleteSignupRoundPayload;
  /** Delete a staff position. */
  deleteStaffPosition: DeleteStaffPositionPayload;
  /** Delete a team member. */
  deleteTeamMember: DeleteTeamMemberPayload;
  /** Delete a ticket. */
  deleteTicket: DeleteTicketPayload;
  /** Delete a ticket type. */
  deleteTicketType: DeleteTicketTypePayload;
  /** Delete a user activity alert. */
  deleteUserActivityAlert: DeleteUserActivityAlertPayload;
  /** Delete a user con profile. */
  deleteUserConProfile: DeleteUserConProfilePayload;
  /** Drop event. */
  dropEvent: DropEventPayload;
  /** Force-confirm a signup into a specific bucket, bypassing capacity limits */
  forceConfirmSignup: ForceConfirmSignupPayload;
  /**
   * Freeze the existing bucket assignments for an event as they currently are.  After doing this, any signups in flex
   * buckets that had a requested bucket will be moved into their requested buckets, and those buckets will be expanded to
   * include them (and the flex bucket shrunk accordingly).  Additionally, this will set the flag on the event that
   * prevents no-preference signups from being moved.
   */
  freezeBucketAssignments: FreezeBucketAssignmentsPayload;
  /** Mark order paid. */
  markOrderPaid: MarkOrderPaidPayload;
  /** Merge users. */
  mergeUsers: MergeUsersPayload;
  /** Move form item. */
  moveFormItem: MoveFormItemPayload;
  /** Move form section. */
  moveFormSection: MoveFormSectionPayload;
  /** Provide event ticket. */
  provideEventTicket: ProvideEventTicketPayload;
  /** Rate event. */
  rateEvent: RateEventPayload;
  /** Regenerates the secret for an OAuth2 application. Returns the new plaintext secret once. */
  regenerateOAuthApplicationSecret: RegenerateOAuthApplicationSecretPayload;
  /** Reject signup request. */
  rejectSignupRequest: RejectSignupRequestPayload;
  /** Rename cms file. */
  renameCmsFile: RenameCmsFilePayload;
  /**
   * In a moderated-signup convention with ranked-choice signups, this operation can be used to undo whatever signup
   * requests from a round haven't yet been accepted or rejected, and rerun the round from wherever that leaves it.  Any
   * undone signup requests will be moved back to the top of the user's queue, so the algorithm will attempt to re-place
   * them in that event if possible.
   */
  rerunModeratedRankedChoiceSignupRound: RerunModeratedRankedChoiceSignupRoundPayload;
  /** Restore dropped event. */
  restoreDroppedEvent: RestoreDroppedEventPayload;
  /** Revokes all tokens and grants for an OAuth application for the current user. */
  revokeAuthorizedApplication: RevokeAuthorizedApplicationPayload;
  /** Sends a preview of a given notification template to the current user. */
  sendNotificationPreview: SendNotificationPreviewPayload;
  /** Set cms variable. */
  setCmsVariable: SetCmsVariablePayload;
  /** Set convention canceled. */
  setConventionCanceled: SetConventionCanceledPayload;
  /** Set whether or not a SignupRankedChoice should prioritize itself if an event is full */
  setSignupRankedChoicePrioritzeWaitlist: SetSignupRankedChoicePrioritizeWaitlistPayload;
  /** Creates a UserConProfile for the currently signed-in user in the current convention. */
  setupMyProfile: SetupMyProfilePayload;
  /** Sort cms navigation items. */
  sortCmsNavigationItems: SortCmsNavigationItemsPayload;
  /** Submit event proposal. */
  submitEventProposal: SubmitEventProposalPayload;
  /** Submit an order.  This triggers payment, unless the order is free. */
  submitOrder: SubmitOrderPayload;
  /** Transition event proposal. */
  transitionEventProposal: TransitionEventProposalPayload;
  /** Update an existing CMS content group. */
  updateCmsContentGroup: UpdateCmsContentGroupPayload;
  /** Update an existing CMS graphql query. */
  updateCmsGraphqlQuery: UpdateCmsGraphqlQueryPayload;
  /** Update an existing CMS layout. */
  updateCmsLayout: UpdateCmsLayoutPayload;
  /** Update an existing CMS navigation item. */
  updateCmsNavigationItem: UpdateCmsNavigationItemPayload;
  /** Update an existing CMS partial. */
  updateCmsPartial: UpdateCmsPartialPayload;
  /** Update an existing convention. */
  updateConvention: UpdateConventionPayload;
  /** Update an existing coupon. */
  updateCoupon: UpdateCouponPayload;
  /** Update an existing department. */
  updateDepartment: UpdateDepartmentPayload;
  /** Update an existing email route. */
  updateEmailRoute: UpdateEmailRoutePayload;
  /** Update an event */
  updateEvent: UpdateEventPayload;
  /** Update an existing event admin notes. */
  updateEventAdminNotes: UpdateEventAdminNotesPayload;
  /** Update an existing event category. */
  updateEventCategory: UpdateEventCategoryPayload;
  /** Update an event proposal */
  updateEventProposal: UpdateEventProposalPayload;
  /** Update an existing event proposal admin notes. */
  updateEventProposalAdminNotes: UpdateEventProposalAdminNotesPayload;
  /** Update an existing form. */
  updateForm: UpdateFormPayload;
  /** Update an existing form item. */
  updateFormItem: UpdateFormItemPayload;
  /** Update an existing form section. */
  updateFormSection: UpdateFormSectionPayload;
  /** Update an existing form. */
  updateFormWithJSON: UpdateFormWithJsonPayload;
  /** Update an existing maximum event provided tickets override. */
  updateMaximumEventProvidedTicketsOverride: UpdateMaximumEventProvidedTicketsOverridePayload;
  /** Updates a notification template for a given event key. */
  updateNotificationTemplate: UpdateNotificationTemplatePayload;
  /** Updates an existing OAuth2 application. */
  updateOAuthApplication: UpdateOAuthApplicationPayload;
  /** Update an existing order. */
  updateOrder: UpdateOrderPayload;
  /** Update an existing order entry. */
  updateOrderEntry: UpdateOrderEntryPayload;
  /** Update an existing organization role. */
  updateOrganizationRole: UpdateOrganizationRolePayload;
  /** Update an existing page. */
  updatePage: UpdatePagePayload;
  /** Update an existing product. */
  updateProduct: UpdateProductPayload;
  /** Update a RankedChoiceUserConstraint by ID. */
  updateRankedChoiceUserConstraint: UpdateRankedChoiceUserConstraintPayload;
  /** Update an existing room. */
  updateRoom: UpdateRoomPayload;
  /** Update an existing root site. */
  updateRootSite: UpdateRootSitePayload;
  /** Update an existing run. */
  updateRun: UpdateRunPayload;
  /** Move a signup into a different bucket, backfilling the vacancy it leaves behind */
  updateSignupBucket: UpdateSignupBucketPayload;
  /** Change whether a signup counts towards the event's total signups and its bucket's slots */
  updateSignupCounted: UpdateSignupCountedPayload;
  /** Change the priority of a SignupRankedChoice in a user's queue */
  updateSignupRankedChoicePriority: UpdateSignupRankedChoicePriorityPayload;
  /** Modify an existing SignupRound */
  updateSignupRound: UpdateSignupRoundPayload;
  /** Update an existing staff position. */
  updateStaffPosition: UpdateStaffPositionPayload;
  /** Update an existing staff position permissions. */
  updateStaffPositionPermissions: UpdateStaffPositionPermissionsPayload;
  /** Update an existing team member. */
  updateTeamMember: UpdateTeamMemberPayload;
  /** Update an existing ticket. */
  updateTicket: UpdateTicketPayload;
  /** Update an existing ticket type. */
  updateTicketType: UpdateTicketTypePayload;
  /** Update an existing user activity alert. */
  updateUserActivityAlert: UpdateUserActivityAlertPayload;
  /** Update an existing user con profile. */
  updateUserConProfile: UpdateUserConProfilePayload;
  /** Withdraw all user con profile signups. */
  withdrawAllUserConProfileSignups: WithdrawAllUserConProfileSignupsPayload;
  /** Withdraw my signup. */
  withdrawMySignup: WithdrawMySignupPayload;
  /** Withdraw signup request. */
  withdrawSignupRequest: WithdrawSignupRequestPayload;
  /** Withdraw user signup. */
  withdrawUserSignup: WithdrawUserSignupPayload;
};


export type MutationAcceptClickwrapAgreementArgs = {
  input: AcceptClickwrapAgreementInput;
};


export type MutationAcceptSignupRequestArgs = {
  input: AcceptSignupRequestInput;
};


export type MutationAddOrderEntryToCurrentPendingOrderArgs = {
  input: AddOrderEntryToCurrentPendingOrderInput;
};


export type MutationAttachImageToEventArgs = {
  input: AttachImageToEventInput;
};


export type MutationAttachImageToEventProposalArgs = {
  input: AttachImageToEventProposalInput;
};


export type MutationCancelOrderArgs = {
  input: CancelOrderInput;
};


export type MutationConvertTicketToEventProvidedArgs = {
  input: ConvertTicketToEventProvidedInput;
};


export type MutationCreateCmsContentGroupArgs = {
  input: CreateCmsContentGroupInput;
};


export type MutationCreateCmsFileArgs = {
  input: CreateCmsFileInput;
};


export type MutationCreateCmsGraphqlQueryArgs = {
  input: CreateCmsGraphqlQueryInput;
};


export type MutationCreateCmsLayoutArgs = {
  input: CreateCmsLayoutInput;
};


export type MutationCreateCmsNavigationItemArgs = {
  input: CreateCmsNavigationItemInput;
};


export type MutationCreateCmsPartialArgs = {
  input: CreateCmsPartialInput;
};


export type MutationCreateConventionArgs = {
  input: CreateConventionInput;
};


export type MutationCreateConventionStripeAccountArgs = {
  input: CreateConventionStripeAccountInput;
};


export type MutationCreateCouponArgs = {
  input: CreateCouponInput;
};


export type MutationCreateCouponApplicationArgs = {
  input: CreateCouponApplicationInput;
};


export type MutationCreateDepartmentArgs = {
  input: CreateDepartmentInput;
};


export type MutationCreateEmailRouteArgs = {
  input: CreateEmailRouteInput;
};


export type MutationCreateEventArgs = {
  input: CreateEventInput;
};


export type MutationCreateEventCategoryArgs = {
  input: CreateEventCategoryInput;
};


export type MutationCreateEventProposalArgs = {
  input: CreateEventProposalInput;
};


export type MutationCreateFillerEventArgs = {
  input: CreateFillerEventInput;
};


export type MutationCreateFormArgs = {
  input: CreateFormInput;
};


export type MutationCreateFormItemArgs = {
  input: CreateFormItemInput;
};


export type MutationCreateFormSectionArgs = {
  input: CreateFormSectionInput;
};


export type MutationCreateFormWithJsonArgs = {
  input: CreateFormWithJsonInput;
};


export type MutationCreateMaximumEventProvidedTicketsOverrideArgs = {
  input: CreateMaximumEventProvidedTicketsOverrideInput;
};


export type MutationCreateMultipleRunsArgs = {
  input: CreateMultipleRunsInput;
};


export type MutationCreateMySignupArgs = {
  input: CreateMySignupInput;
};


export type MutationCreateOAuthApplicationArgs = {
  input: CreateOAuthApplicationInput;
};


export type MutationCreateOrUpdateRunForEventArgs = {
  input: CreateOrUpdateRunForEventInput;
};


export type MutationCreateOrderArgs = {
  input: CreateOrderInput;
};


export type MutationCreateOrderEntryArgs = {
  input: CreateOrderEntryInput;
};


export type MutationCreateOrganizationRoleArgs = {
  input: CreateOrganizationRoleInput;
};


export type MutationCreatePageArgs = {
  input: CreatePageInput;
};


export type MutationCreateProductArgs = {
  input: CreateProductInput;
};


export type MutationCreateRankedChoiceUserConstraintArgs = {
  input: CreateRankedChoiceUserConstraintInput;
};


export type MutationCreateRoomArgs = {
  input: CreateRoomInput;
};


export type MutationCreateRunArgs = {
  input: CreateRunInput;
};


export type MutationCreateSignupRankedChoiceArgs = {
  input: CreateSignupRankedChoiceInput;
};


export type MutationCreateSignupRequestArgs = {
  input: CreateSignupRequestInput;
};


export type MutationCreateSignupRoundArgs = {
  input: CreateSignupRoundInput;
};


export type MutationCreateStaffPositionArgs = {
  input: CreateStaffPositionInput;
};


export type MutationCreateTeamMemberArgs = {
  input: CreateTeamMemberInput;
};


export type MutationCreateTicketArgs = {
  input: CreateTicketInput;
};


export type MutationCreateTicketTypeArgs = {
  input: CreateTicketTypeInput;
};


export type MutationCreateUserActivityAlertArgs = {
  input: CreateUserActivityAlertInput;
};


export type MutationCreateUserConProfileArgs = {
  input: CreateUserConProfileInput;
};


export type MutationCreateUserSignupArgs = {
  input: CreateUserSignupInput;
};


export type MutationDeleteCmsContentGroupArgs = {
  input: DeleteCmsContentGroupInput;
};


export type MutationDeleteCmsFileArgs = {
  input: DeleteCmsFileInput;
};


export type MutationDeleteCmsGraphqlQueryArgs = {
  input: DeleteCmsGraphqlQueryInput;
};


export type MutationDeleteCmsLayoutArgs = {
  input: DeleteCmsLayoutInput;
};


export type MutationDeleteCmsNavigationItemArgs = {
  input: DeleteCmsNavigationItemInput;
};


export type MutationDeleteCmsPartialArgs = {
  input: DeleteCmsPartialInput;
};


export type MutationDeleteCmsVariableArgs = {
  input: DeleteCmsVariableInput;
};


export type MutationDeleteCouponArgs = {
  input: DeleteCouponInput;
};


export type MutationDeleteCouponApplicationArgs = {
  input: DeleteCouponApplicationInput;
};


export type MutationDeleteDepartmentArgs = {
  input: DeleteDepartmentInput;
};


export type MutationDeleteEmailRouteArgs = {
  input: DeleteEmailRouteInput;
};


export type MutationDeleteEventCategoryArgs = {
  input: DeleteEventCategoryInput;
};


export type MutationDeleteEventProposalArgs = {
  input: DeleteEventProposalInput;
};


export type MutationDeleteFormArgs = {
  input: DeleteFormInput;
};


export type MutationDeleteFormItemArgs = {
  input: DeleteFormItemInput;
};


export type MutationDeleteFormSectionArgs = {
  input: DeleteFormSectionInput;
};


export type MutationDeleteMaximumEventProvidedTicketsOverrideArgs = {
  input: DeleteMaximumEventProvidedTicketsOverrideInput;
};


export type MutationDeleteOAuthApplicationArgs = {
  input: DeleteOAuthApplicationInput;
};


export type MutationDeleteOrderEntryArgs = {
  input: DeleteOrderEntryInput;
};


export type MutationDeleteOrganizationRoleArgs = {
  input: DeleteOrganizationRoleInput;
};


export type MutationDeletePageArgs = {
  input: DeletePageInput;
};


export type MutationDeleteProductArgs = {
  input: DeleteProductInput;
};


export type MutationDeleteRankedChoiceUserConstraintArgs = {
  input: DeleteRankedChoiceUserConstraintInput;
};


export type MutationDeleteRoomArgs = {
  input: DeleteRoomInput;
};


export type MutationDeleteRunArgs = {
  input: DeleteRunInput;
};


export type MutationDeleteSignupRankedChoiceArgs = {
  input: DeleteSignupRankedChoiceInput;
};


export type MutationDeleteSignupRoundArgs = {
  input: DeleteSignupRoundInput;
};


export type MutationDeleteStaffPositionArgs = {
  input: DeleteStaffPositionInput;
};


export type MutationDeleteTeamMemberArgs = {
  input: DeleteTeamMemberInput;
};


export type MutationDeleteTicketArgs = {
  input: DeleteTicketInput;
};


export type MutationDeleteTicketTypeArgs = {
  input: DeleteTicketTypeInput;
};


export type MutationDeleteUserActivityAlertArgs = {
  input: DeleteUserActivityAlertInput;
};


export type MutationDeleteUserConProfileArgs = {
  input: DeleteUserConProfileInput;
};


export type MutationDropEventArgs = {
  input: DropEventInput;
};


export type MutationForceConfirmSignupArgs = {
  input: ForceConfirmSignupInput;
};


export type MutationFreezeBucketAssignmentsArgs = {
  input: FreezeBucketAssignmentsInput;
};


export type MutationMarkOrderPaidArgs = {
  input: MarkOrderPaidInput;
};


export type MutationMergeUsersArgs = {
  input: MergeUsersInput;
};


export type MutationMoveFormItemArgs = {
  input: MoveFormItemInput;
};


export type MutationMoveFormSectionArgs = {
  input: MoveFormSectionInput;
};


export type MutationProvideEventTicketArgs = {
  input: ProvideEventTicketInput;
};


export type MutationRateEventArgs = {
  input: RateEventInput;
};


export type MutationRegenerateOAuthApplicationSecretArgs = {
  input: RegenerateOAuthApplicationSecretInput;
};


export type MutationRejectSignupRequestArgs = {
  input: RejectSignupRequestInput;
};


export type MutationRenameCmsFileArgs = {
  input: RenameCmsFileInput;
};


export type MutationRerunModeratedRankedChoiceSignupRoundArgs = {
  input: RerunModeratedRankedChoiceSignupRoundInput;
};


export type MutationRestoreDroppedEventArgs = {
  input: RestoreDroppedEventInput;
};


export type MutationRevokeAuthorizedApplicationArgs = {
  input: RevokeAuthorizedApplicationInput;
};


export type MutationSendNotificationPreviewArgs = {
  input: SendNotificationPreviewInput;
};


export type MutationSetCmsVariableArgs = {
  input: SetCmsVariableInput;
};


export type MutationSetConventionCanceledArgs = {
  input: SetConventionCanceledInput;
};


export type MutationSetSignupRankedChoicePrioritzeWaitlistArgs = {
  input: SetSignupRankedChoicePrioritizeWaitlistInput;
};


export type MutationSetupMyProfileArgs = {
  input: SetupMyProfileInput;
};


export type MutationSortCmsNavigationItemsArgs = {
  input: SortCmsNavigationItemsInput;
};


export type MutationSubmitEventProposalArgs = {
  input: SubmitEventProposalInput;
};


export type MutationSubmitOrderArgs = {
  input: SubmitOrderInput;
};


export type MutationTransitionEventProposalArgs = {
  input: TransitionEventProposalInput;
};


export type MutationUpdateCmsContentGroupArgs = {
  input: UpdateCmsContentGroupInput;
};


export type MutationUpdateCmsGraphqlQueryArgs = {
  input: UpdateCmsGraphqlQueryInput;
};


export type MutationUpdateCmsLayoutArgs = {
  input: UpdateCmsLayoutInput;
};


export type MutationUpdateCmsNavigationItemArgs = {
  input: UpdateCmsNavigationItemInput;
};


export type MutationUpdateCmsPartialArgs = {
  input: UpdateCmsPartialInput;
};


export type MutationUpdateConventionArgs = {
  input: UpdateConventionInput;
};


export type MutationUpdateCouponArgs = {
  input: UpdateCouponInput;
};


export type MutationUpdateDepartmentArgs = {
  input: UpdateDepartmentInput;
};


export type MutationUpdateEmailRouteArgs = {
  input: UpdateEmailRouteInput;
};


export type MutationUpdateEventArgs = {
  input: UpdateEventInput;
};


export type MutationUpdateEventAdminNotesArgs = {
  input: UpdateEventAdminNotesInput;
};


export type MutationUpdateEventCategoryArgs = {
  input: UpdateEventCategoryInput;
};


export type MutationUpdateEventProposalArgs = {
  input: UpdateEventProposalInput;
};


export type MutationUpdateEventProposalAdminNotesArgs = {
  input: UpdateEventProposalAdminNotesInput;
};


export type MutationUpdateFormArgs = {
  input: UpdateFormInput;
};


export type MutationUpdateFormItemArgs = {
  input: UpdateFormItemInput;
};


export type MutationUpdateFormSectionArgs = {
  input: UpdateFormSectionInput;
};


export type MutationUpdateFormWithJsonArgs = {
  input: UpdateFormWithJsonInput;
};


export type MutationUpdateMaximumEventProvidedTicketsOverrideArgs = {
  input: UpdateMaximumEventProvidedTicketsOverrideInput;
};


export type MutationUpdateNotificationTemplateArgs = {
  input: UpdateNotificationTemplateInput;
};


export type MutationUpdateOAuthApplicationArgs = {
  input: UpdateOAuthApplicationInput;
};


export type MutationUpdateOrderArgs = {
  input: UpdateOrderInput;
};


export type MutationUpdateOrderEntryArgs = {
  input: UpdateOrderEntryInput;
};


export type MutationUpdateOrganizationRoleArgs = {
  input: UpdateOrganizationRoleInput;
};


export type MutationUpdatePageArgs = {
  input: UpdatePageInput;
};


export type MutationUpdateProductArgs = {
  input: UpdateProductInput;
};


export type MutationUpdateRankedChoiceUserConstraintArgs = {
  input: UpdateRankedChoiceUserConstraintInput;
};


export type MutationUpdateRoomArgs = {
  input: UpdateRoomInput;
};


export type MutationUpdateRootSiteArgs = {
  input: UpdateRootSiteInput;
};


export type MutationUpdateRunArgs = {
  input: UpdateRunInput;
};


export type MutationUpdateSignupBucketArgs = {
  input: UpdateSignupBucketInput;
};


export type MutationUpdateSignupCountedArgs = {
  input: UpdateSignupCountedInput;
};


export type MutationUpdateSignupRankedChoicePriorityArgs = {
  input: UpdateSignupRankedChoicePriorityInput;
};


export type MutationUpdateSignupRoundArgs = {
  input: UpdateSignupRoundInput;
};


export type MutationUpdateStaffPositionArgs = {
  input: UpdateStaffPositionInput;
};


export type MutationUpdateStaffPositionPermissionsArgs = {
  input: UpdateStaffPositionPermissionsInput;
};


export type MutationUpdateTeamMemberArgs = {
  input: UpdateTeamMemberInput;
};


export type MutationUpdateTicketArgs = {
  input: UpdateTicketInput;
};


export type MutationUpdateTicketTypeArgs = {
  input: UpdateTicketTypeInput;
};


export type MutationUpdateUserActivityAlertArgs = {
  input: UpdateUserActivityAlertInput;
};


export type MutationUpdateUserConProfileArgs = {
  input: UpdateUserConProfileInput;
};


export type MutationWithdrawAllUserConProfileSignupsArgs = {
  input: WithdrawAllUserConProfileSignupsInput;
};


export type MutationWithdrawMySignupArgs = {
  input: WithdrawMySignupInput;
};


export type MutationWithdrawSignupRequestArgs = {
  input: WithdrawSignupRequestInput;
};


export type MutationWithdrawUserSignupArgs = {
  input: WithdrawUserSignupInput;
};

/** A report grouping convention attendees into those new to the organization and those who have attended before. */
export type NewAndReturningAttendees = {
  __typename: 'NewAndReturningAttendees';
  /** Attendance counts per attendee across all conventions in the organization, used to distinguish new attendees from returning ones. */
  organization_attendance_counts: Array<OrganizationAttendanceCount>;
};

/** A condition that must be met for a notification to be sent to a destination. */
export type NotificationCondition = {
  __typename: 'NotificationCondition';
  /** The type of condition. */
  condition_type: NotificationConditionType;
  /** The value of the condition.  This will vary depending on the condition type. */
  value?: Maybe<Scalars['Json']['output']>;
};

/** An input type for creating or updating conditions that must be met for a notification to be sent to a destination. */
export type NotificationConditionInput = {
  /** The type of condition. */
  conditionType: NotificationConditionType;
  /** The value of the condition.  This will vary depending on the condition type. */
  value?: InputMaybe<Scalars['Json']['input']>;
};

/** The type of a notification condition. This is used to determine what kind of condition it is and how to evaluate it. */
export enum NotificationConditionType {
  EventCategory = 'EVENT_CATEGORY'
}

/**
 * A destination that notifications will be sent to. This can be a user, a staff position, or a dynamic destination.
 * Only one of these can be present.
 */
export type NotificationDestination = {
  __typename: 'NotificationDestination';
  /** Conditions that must be met for this destination to be used */
  conditions?: Maybe<Array<NotificationCondition>>;
  /** A dynamic destination that will be used to determine the actual destination */
  dynamic_destination?: Maybe<NotificationDynamicDestination>;
  /** The ID of the notification destination */
  id: Scalars['ID']['output'];
  /** The object that will send the notification */
  source: NotificationSource;
  /** The staff position that will receive the notification */
  staff_position?: Maybe<StaffPosition>;
  /** The user profile that will receive the notification */
  user_con_profile?: Maybe<UserConProfile>;
};

/** Input type for creating or updating a notification destination. */
export type NotificationDestinationInput = {
  /** The conditions under which the notification will be sent to this destination */
  conditions?: InputMaybe<Array<NotificationConditionInput>>;
  /** The dynamic destination to send the notification to */
  dynamicDestination?: InputMaybe<NotificationDynamicDestination>;
  /** The ID of the staff position to send the notification to */
  staffPositionId?: InputMaybe<Scalars['ID']['input']>;
  /** The ID of the user con profile to send the notification to */
  userConProfileId?: InputMaybe<Scalars['ID']['input']>;
};

/**
 * A dynamic destination for notifications.  Dynamic destinations are evaluated at runtime to determine
 * the actual destination for a notification.
 */
export enum NotificationDynamicDestination {
  EventProposalOwner = 'EVENT_PROPOSAL_OWNER',
  EventTeamMembers = 'EVENT_TEAM_MEMBERS',
  OrderUserConProfile = 'ORDER_USER_CON_PROFILE',
  SignupRankedChoiceUserConProfile = 'SIGNUP_RANKED_CHOICE_USER_CON_PROFILE',
  SignupRequestUserConProfile = 'SIGNUP_REQUEST_USER_CON_PROFILE',
  SignupUserConProfile = 'SIGNUP_USER_CON_PROFILE',
  TicketUserConProfile = 'TICKET_USER_CON_PROFILE',
  TriggeringUser = 'TRIGGERING_USER',
  UserActivityAlertDestinations = 'USER_ACTIVITY_ALERT_DESTINATIONS'
}

/** A notification event. This is the event that will trigger a notification to be sent out. */
export type NotificationEvent = {
  __typename: 'NotificationEvent';
  /** The condition types that are allowed for this notification event. */
  allowed_condition_types: Array<NotificationConditionType>;
  /** The dynamic destinations that are allowed for this notification event. */
  allowed_dynamic_destinations: Array<NotificationDynamicDestination>;
  /** The category of the notification event. */
  category: Scalars['String']['output'];
  /** The key of the notification event. */
  key: NotificationEventKey;
  /** Whether this notification event sends SMS notifications. */
  sends_sms: Scalars['Boolean']['output'];
};

/** An event that can trigger a notification. */
export enum NotificationEventKey {
  EventsEventUpdated = 'EVENTS_EVENT_UPDATED',
  EventProposalsNewProposal = 'EVENT_PROPOSALS_NEW_PROPOSAL',
  EventProposalsProposalSubmitConfirmation = 'EVENT_PROPOSALS_PROPOSAL_SUBMIT_CONFIRMATION',
  EventProposalsProposalUpdated = 'EVENT_PROPOSALS_PROPOSAL_UPDATED',
  EventProposalsUnfinishedDraftReminder = 'EVENT_PROPOSALS_UNFINISHED_DRAFT_REMINDER',
  OrdersCancelled = 'ORDERS_CANCELLED',
  OrdersPurchased = 'ORDERS_PURCHASED',
  SignupsHoldExpired = 'SIGNUPS_HOLD_EXPIRED',
  SignupsNewSignup = 'SIGNUPS_NEW_SIGNUP',
  SignupsRegistrationPolicyChangeMovedSignups = 'SIGNUPS_REGISTRATION_POLICY_CHANGE_MOVED_SIGNUPS',
  SignupsSignupConfirmation = 'SIGNUPS_SIGNUP_CONFIRMATION',
  SignupsUserSignupMoved = 'SIGNUPS_USER_SIGNUP_MOVED',
  SignupsWithdrawal = 'SIGNUPS_WITHDRAWAL',
  SignupsWithdrawConfirmation = 'SIGNUPS_WITHDRAW_CONFIRMATION',
  SignupQueueNoTicketReminder = 'SIGNUP_QUEUE_NO_TICKET_REMINDER',
  SignupRequestsNewSignupRequest = 'SIGNUP_REQUESTS_NEW_SIGNUP_REQUEST',
  SignupRequestsRequestAccepted = 'SIGNUP_REQUESTS_REQUEST_ACCEPTED',
  TicketsPurchased = 'TICKETS_PURCHASED',
  UserActivityAlertsAlert = 'USER_ACTIVITY_ALERTS_ALERT'
}

export type NotificationSource = UserActivityAlert;

/**
 * A notification template. When a notifiable event happens, this template will be used to send out notifications
 * about it.
 */
export type NotificationTemplate = {
  __typename: 'NotificationTemplate';
  /** A Liquid template containing the email body for this notification in HTML. */
  body_html?: Maybe<Scalars['String']['output']>;
  /** A Liquid template containing the SMS body for this notification. */
  body_sms?: Maybe<Scalars['String']['output']>;
  /** A Liquid template containing the email body for this notification in plain text. */
  body_text?: Maybe<Scalars['String']['output']>;
  /** The event key that this notification template is sent for. */
  event_key: NotificationEventKey;
  /** The ID of the notification template */
  id: Scalars['ID']['output'];
  /** The destinations that this notification will be sent to. */
  notification_destinations: Array<NotificationDestination>;
  /** The email subject for this notification. */
  subject?: Maybe<Scalars['String']['output']>;
};

export type NotificationTemplateInput = {
  body_html?: InputMaybe<Scalars['String']['input']>;
  body_sms?: InputMaybe<Scalars['String']['input']>;
  body_text?: InputMaybe<Scalars['String']['input']>;
  subject?: InputMaybe<Scalars['String']['input']>;
};

/** An OAuth2 application registered in this Intercode instance. */
export type OAuthApplication = {
  __typename: 'OAuthApplication';
  /** Whether this application is confidential (can keep its secret secure). */
  confidential: Scalars['Boolean']['output'];
  /** The internal database ID of the application. */
  id: Scalars['ID']['output'];
  /** Whether this is the built-in Intercode frontend application. */
  is_intercode_frontend: Scalars['Boolean']['output'];
  /** The display name of the application. */
  name: Scalars['String']['output'];
  /** The allowed redirect URI(s), one per line. */
  redirect_uri?: Maybe<Scalars['String']['output']>;
  /** The OAuth scopes this application is allowed to request. */
  scopes: Array<Scalars['String']['output']>;
  /** The OAuth client ID (UID) of the application. */
  uid: Scalars['String']['output'];
};

/** Input for creating or updating an OAuth2 application. */
export type OAuthApplicationInput = {
  /** Whether the application can keep its client secret confidential. */
  confidential?: InputMaybe<Scalars['Boolean']['input']>;
  /** The display name of the application. */
  name?: InputMaybe<Scalars['String']['input']>;
  /** The allowed redirect URI(s), one per line. */
  redirect_uri?: InputMaybe<Scalars['String']['input']>;
  /** The OAuth scopes this application is allowed to request. */
  scopes?: InputMaybe<Array<Scalars['String']['input']>>;
};

/** A purchase, or a shopping cart that has not yet been paid for */
export type Order = {
  __typename: 'Order';
  /** The payment processor's ID for the charge, if one was made */
  charge_id?: Maybe<Scalars['String']['output']>;
  /** The coupons applied to this order */
  coupon_applications: Array<CouponApplication>;
  /** The ID of this order */
  id: Scalars['ID']['output'];
  /** The lines of this order */
  order_entries: Array<OrderEntry>;
  /** When this order was paid for */
  paid_at?: Maybe<Scalars['Date']['output']>;
  /** The amount paid */
  payment_amount?: Maybe<Money>;
  /**
   * Generates a Stripe PaymentIntent for this order and returns the client secret from that
   * PaymentIntent. This can be used to start a payment on the client side, for example using
   * Apple Pay or Google Pay.
   */
  payment_intent_client_secret: Scalars['String']['output'];
  /** A note about how this order was paid */
  payment_note?: Maybe<Scalars['String']['output']>;
  /** Where this order is in the purchasing process */
  status: OrderStatus;
  /** When this order was submitted */
  submitted_at?: Maybe<Scalars['Date']['output']>;
  /** The price after discounts */
  total_price: Money;
  /** The price before discounts */
  total_price_before_discounts: Money;
  /** The person who placed this order */
  user_con_profile: UserConProfile;
};

/** One line of an order: a quantity of a product */
export type OrderEntry = {
  __typename: 'OrderEntry';
  /** A human-readable summary of what this entry is for */
  describe_products: Scalars['String']['output'];
  /** The ID of this order entry */
  id: Scalars['ID']['output'];
  /** The order containing this entry */
  order: Order;
  /** The total price of this entry */
  price: Money;
  /** The price of each item in this entry */
  price_per_item: Money;
  /** The product being ordered */
  product: Product;
  /** The variant of the product, if it has variants */
  product_variant?: Maybe<ProductVariant>;
  /** The number of items ordered */
  quantity: Scalars['Int']['output'];
  /** The run this entry is for, if it is for a particular run */
  run?: Maybe<Run>;
};

export type OrderEntryInput = {
  price_per_item?: InputMaybe<MoneyInput>;
  productId?: InputMaybe<Scalars['ID']['input']>;
  productVariantId?: InputMaybe<Scalars['ID']['input']>;
  quantity?: InputMaybe<Scalars['Int']['input']>;
  runId?: InputMaybe<Scalars['ID']['input']>;
  ticketId?: InputMaybe<Scalars['ID']['input']>;
};

export type OrderFiltersInput = {
  id?: InputMaybe<Scalars['ID']['input']>;
  status?: InputMaybe<Array<Scalars['String']['input']>>;
  user_name?: InputMaybe<Scalars['String']['input']>;
};

export type OrderInput = {
  payment_amount?: InputMaybe<MoneyInput>;
  payment_note?: InputMaybe<Scalars['String']['input']>;
};

/** How many of something have been ordered in orders of one status */
export type OrderQuantityByStatus = {
  __typename: 'OrderQuantityByStatus';
  /** The number ordered */
  quantity: Scalars['Int']['output'];
  /** The status of the orders */
  status: Scalars['String']['output'];
};

export enum OrderStatus {
  /** Order has been cancelled */
  Cancelled = 'cancelled',
  /** Order has been submitted and paid */
  Paid = 'paid',
  /** Order has not yet been submitted */
  Pending = 'pending',
  /** Order is submitted but not yet paid */
  Unpaid = 'unpaid'
}

/** One page of a longer list of results */
export type OrdersPagination = PaginationInterface & {
  __typename: 'OrdersPagination';
  /** The number of the page currently being returned in this query */
  current_page: Scalars['Int']['output'];
  /** The results on this page */
  entries: Array<Order>;
  /** The number of items per page currently being returned in this query */
  per_page: Scalars['Int']['output'];
  /** The total number of items in the paginated list (across all pages) */
  total_entries: Scalars['Int']['output'];
  /** The total number of pages in the paginated list */
  total_pages: Scalars['Int']['output'];
};

/** A group that runs one or more conventions */
export type Organization = {
  __typename: 'Organization';
  /** The conventions this organization runs */
  conventions: Array<Convention>;
  /** Whether you can manage who has access to this organization */
  current_ability_can_manage_access: Scalars['Boolean']['output'];
  /** The ID of this organization */
  id: Scalars['ID']['output'];
  /** The name of this organization */
  name: Scalars['String']['output'];
  /** The roles within this organization */
  organization_roles: Array<OrganizationRole>;
};

/** Attendance data for a single attendee across all conventions in the organization. */
export type OrganizationAttendanceCount = {
  __typename: 'OrganizationAttendanceCount';
  /** All conventions in the organization that this attendee has attended. */
  attended_conventions: Array<Convention>;
  /** The attendee's profile for the current convention. */
  current_convention_user_con_profile: UserConProfile;
  /** IDs of all the attendee's profiles across conventions in the organization. */
  user_con_profiles: Array<UserConProfile>;
  /** The ID of the user account for this attendee. */
  user_id: Scalars['ID']['output'];
};

/** A role within an organization that grants permissions to its members */
export type OrganizationRole = {
  __typename: 'OrganizationRole';
  /** The ID of this organization role */
  id: Scalars['ID']['output'];
  /** The name of this role */
  name: Scalars['String']['output'];
  /** The organization this role belongs to */
  organization: Organization;
  /** The permissions this role grants */
  permissions: Array<Permission>;
  /** The users who have this role */
  users: Array<User>;
};

export type OrganizationRoleInput = {
  name?: InputMaybe<Scalars['String']['input']>;
};

/** A CMS page, viewable at a location under `/pages/`. */
export type Page = {
  __typename: 'Page';
  /** Notes on this page that will be visible to site admins */
  admin_notes?: Maybe<Scalars['String']['output']>;
  /**
   * If present, the layout to use for rendering this page.  If not, this page will use the default layout for its CMS
   * parent.
   */
  cms_layout?: Maybe<CmsLayout>;
  /** The content of this page, in Liquid format */
  content?: Maybe<Scalars['String']['output']>;
  /** The rendered content of this page, in HTML format */
  content_html: Scalars['String']['output'];
  /** Is the user making this request allowed to delete this page? */
  current_ability_can_delete: Scalars['Boolean']['output'];
  /** Is the user making this request allowed to update this page? */
  current_ability_can_update: Scalars['Boolean']['output'];
  /** If true, this page will not be indexed for full-text search. */
  hidden_from_search: Scalars['Boolean']['output'];
  /** The ID of this page. */
  id: Scalars['ID']['output'];
  /**
   * If present, this value will be used in the `<meta property="og:description">` and
   * `<meta name="description">` tags in the `<head>` of this page, which are used as the
   * preview text for links to this page on web sites such as Facebook, Twitter, etc.
   *
   * If absent, the description text will be automatically generated from the page content.
   */
  meta_description?: Maybe<Scalars['String']['output']>;
  /** The title of this page */
  name?: Maybe<Scalars['String']['output']>;
  /** An automatically-generated list of CMS partials referenced by this page (and any partials referenced by those, etc.) */
  referenced_partials: Array<CmsPartial>;
  /**
   * If true, this page will not require the user to agree to the site's clickwrap agreement (if applicable) in order to
   * view it.  This should be used on any pages referenced in the clickwrap agreement, such as site policies.
   */
  skip_clickwrap_agreement?: Maybe<Scalars['Boolean']['output']>;
  /** The URL portion after `/pages/` at which this page can be viewed */
  slug?: Maybe<Scalars['String']['output']>;
};

/** A CMS page. */
export type PageInput = {
  /** Notes on this page that will be visible to site admins */
  admin_notes?: InputMaybe<Scalars['String']['input']>;
  /**
   * If present, the ID of the layout to use for rendering this page.  If not, this page will use the default layout for
   * its CMS parent.
   */
  cmsLayoutId?: InputMaybe<Scalars['ID']['input']>;
  /** The content of this page, in Liquid format */
  content?: InputMaybe<Scalars['String']['input']>;
  /** If true, this page will not be indexed for full-text search. */
  hidden_from_search?: InputMaybe<Scalars['Boolean']['input']>;
  /**
   * If present, this value will be used in the `<meta property="og:description">` and
   * `<meta name="description">` tags in the `<head>` of this page, which are used as the
   * preview text for links to this page on web sites such as Facebook, Twitter, etc.
   *
   * If absent, the description text will be automatically generated from the page content.
   */
  metaDescription?: InputMaybe<Scalars['String']['input']>;
  /** The title of this page */
  name?: InputMaybe<Scalars['String']['input']>;
  /**
   * If true, this page will not require the user to agree to the site's clickwrap agreement (if applicable) in order to
   * view it.  This should be used on any pages referenced in the clickwrap agreement, such as site policies.
   */
  skip_clickwrap_agreement?: InputMaybe<Scalars['Boolean']['input']>;
  /** The URL portion after `/pages/` at which this page can be viewed */
  slug?: InputMaybe<Scalars['String']['input']>;
};

/**
 * PaginationInterface provides a way to use offset-based pagination on a list of objects. This
 * is useful for UIs such as Intercode's table views, which provide a way to jump between numbered
 * pages.
 *
 * Page numbers in PaginationInterface are 1-based (so, the first page is page 1, then page 2,
 * etc.) The number of items per page can be controlled via the per_page argument on paginated
 * fields. It defaults to 20, and can go up to 200.
 *
 * Offset-based pagination is different from
 * [Relay's cursor-based pagination](https://relay.dev/graphql/connections.htm) that is more
 * commonly used in GraphQL APIs. We chose to go with an offset-based approach due to our UI
 * needs, but if a cursor-based approach is desirable in the future, we may also implement Relay
 * connections alongside our existing pagination fields.
 */
export type PaginationInterface = {
  /** The number of the page currently being returned in this query */
  current_page: Scalars['Int']['output'];
  /** The number of items per page currently being returned in this query */
  per_page: Scalars['Int']['output'];
  /** The total number of items in the paginated list (across all pages) */
  total_entries: Scalars['Int']['output'];
  /** The total number of pages in the paginated list */
  total_pages: Scalars['Int']['output'];
};

export type PayWhatYouWantInput = {
  allowedCurrencyCodes?: InputMaybe<Array<Scalars['String']['input']>>;
  maximumAmount?: InputMaybe<MoneyInput>;
  minimumAmount?: InputMaybe<MoneyInput>;
  suggestedAmount?: InputMaybe<MoneyInput>;
};

export type PayWhatYouWantValue = {
  __typename: 'PayWhatYouWantValue';
  allowed_currency_codes?: Maybe<Array<Scalars['String']['output']>>;
  maximum_amount?: Maybe<Money>;
  minimum_amount?: Maybe<Money>;
  suggested_amount?: Maybe<Money>;
};

/** How should an order be paid for? */
export enum PaymentMode {
  Free = 'free',
  Later = 'later',
  /** @deprecated Please use payment_intent instead */
  Now = 'now',
  PaymentIntent = 'payment_intent'
}

export type Permission = {
  __typename: 'Permission';
  id: Scalars['ID']['output'];
  model: PermissionedModel;
  permission: Scalars['String']['output'];
  role: PermissionedRole;
};

export type PermissionInput = {
  modelId?: InputMaybe<Scalars['ID']['input']>;
  model_type?: InputMaybe<PermissionedModelTypeIndicator>;
  permission: Scalars['String']['input'];
  roleId?: InputMaybe<Scalars['ID']['input']>;
  role_type?: InputMaybe<PermissionedRoleTypeIndicator>;
};

export type PermissionedModel = CmsContentGroup | Convention | EventCategory;

export enum PermissionedModelTypeIndicator {
  CmsContentGroup = 'CmsContentGroup',
  Convention = 'Convention',
  EventCategory = 'EventCategory'
}

export type PermissionedRole = OrganizationRole | StaffPosition;

export enum PermissionedRoleTypeIndicator {
  OrganizationRole = 'OrganizationRole',
  StaffPosition = 'StaffPosition'
}

export enum PricingStrategy {
  /** Fixed price */
  Fixed = 'fixed',
  /** Pay-what-you-want price */
  PayWhatYouWant = 'pay_what_you_want',
  /** Price that changes over time */
  ScheduledValue = 'scheduled_value'
}

/** How a price is determined, which may change over time */
export type PricingStructure = {
  __typename: 'PricingStructure';
  /** The price at a given time, defaulting to now */
  price?: Maybe<Money>;
  /** The way the price is determined */
  pricing_strategy: PricingStrategy;
  /** The settings for the pricing strategy */
  value: PricingStructureValue;
};


/** How a price is determined, which may change over time */
export type PricingStructurePriceArgs = {
  time?: InputMaybe<Scalars['Date']['input']>;
};

export type PricingStructureInput = {
  fixed_value?: InputMaybe<MoneyInput>;
  pay_what_you_want_value?: InputMaybe<PayWhatYouWantInput>;
  pricing_strategy: PricingStrategy;
  scheduled_value?: InputMaybe<ScheduledMoneyValueInput>;
};

export type PricingStructureValue = Money | PayWhatYouWantValue | ScheduledMoneyValue;

/** An attendee's printable schedule */
export type PrintableAttendee = {
  __typename: 'PrintableAttendee';
  /** The ID of the attendee's profile */
  id: Scalars['ID']['output'];
  /** The attendee's name in Last, First format */
  name_inverted: Scalars['String']['output'];
  /** Signups that aren't withdrawn, in order of start time */
  signups: Array<PrintableAttendeeSignup>;
  /** Reports for the events the attendee runs */
  team_member_events: Array<PrintableEvent>;
};

/** One of an attendee's signups, as printed on their schedule */
export type PrintableAttendeeSignup = {
  __typename: 'PrintableAttendeeSignup';
  /** The ID of the signup */
  id: Scalars['ID']['output'];
  /** The run signed up for */
  run: PrintableScheduleRun;
  /** The state of the signup */
  state: SignupState;
};

/** One page of attendees' printable schedules */
export type PrintableAttendeesPagination = PaginationInterface & {
  __typename: 'PrintableAttendeesPagination';
  /** The number of the page currently being returned in this query */
  current_page: Scalars['Int']['output'];
  /** The results on this page */
  entries: Array<PrintableAttendee>;
  /** The number of items per page currently being returned in this query */
  per_page: Scalars['Int']['output'];
  /** The total number of items in the paginated list (across all pages) */
  total_entries: Scalars['Int']['output'];
  /** The total number of pages in the paginated list */
  total_pages: Scalars['Int']['output'];
};

/** A registration bucket's capacity */
export type PrintableBucket = {
  __typename: 'PrintableBucket';
  /** The ID of the bucket */
  id: Scalars['ID']['output'];
  /** The minimum number of attendees for this bucket */
  minimum_slots?: Maybe<Scalars['Int']['output']>;
  /** The name of the bucket */
  name: Scalars['String']['output'];
  /** Whether the bucket has a limited number of slots */
  slots_limited: Scalars['Boolean']['output'];
  /** The maximum number of attendees for this bucket */
  total_slots?: Maybe<Scalars['Int']['output']>;
};

/** An event, as printed on an event report */
export type PrintableEvent = {
  __typename: 'PrintableEvent';
  /** The event's registration buckets */
  buckets: Array<PrintableBucket>;
  /** The ID of the event */
  id: Scalars['ID']['output'];
  /** The runs, in order of start time */
  runs: Array<PrintableEventRun>;
  /** The plural, titleized name for the event's team members */
  team_member_heading: Scalars['String']['output'];
  /** The names of the team members */
  team_member_names: Array<Scalars['String']['output']>;
  /** The title of the event */
  title: Scalars['String']['output'];
};

/** A run and its signups, as printed on an event report */
export type PrintableEventRun = {
  __typename: 'PrintableEventRun';
  /** The number of open slots across all limited buckets */
  available_slot_count: Scalars['Int']['output'];
  /** Confirmed counts by bucket, if there's more than one bucket */
  confirmed_buckets_description?: Maybe<Scalars['String']['output']>;
  /** The number of confirmed signups */
  confirmed_count: Scalars['Int']['output'];
  /** Confirmed signups, sorted by name */
  confirmed_signups: Array<PrintableEventSignup>;
  /** The ID of the run */
  id: Scalars['ID']['output'];
  /** The names of the run's rooms */
  room_names: Array<Scalars['String']['output']>;
  /** When the run starts */
  starts_at: Scalars['Date']['output'];
  /** The suffix distinguishing this run from the event's other runs */
  title_suffix?: Maybe<Scalars['String']['output']>;
  /** The number of waitlisted signups */
  waitlist_count: Scalars['Int']['output'];
  /** Waitlisted signups, in signup order */
  waitlisted_signups: Array<PrintableEventSignup>;
};

/** A signup, as listed on a printable event report */
export type PrintableEventSignup = {
  __typename: 'PrintableEventSignup';
  /** Whether the signup counts towards the run's totals */
  counted: Scalars['Boolean']['output'];
  /** The ID of the signup */
  id: Scalars['ID']['output'];
  /** The attendee's name in Last, First format */
  name_inverted: Scalars['String']['output'];
  /** The name of the bucket the attendee asked for */
  requested_bucket_name?: Maybe<Scalars['String']['output']>;
};

/** The data for a convention's printable reports */
export type PrintableReports = {
  __typename: 'PrintableReports';
  /** One attendee's printable schedule */
  attendee: PrintableAttendee;
  /** The schedules of everyone with a ticket, sorted by name */
  attendees_paginated: PrintableAttendeesPagination;
  /** Every event that isn't a volunteer event, with its signups */
  events: Array<PrintableEvent>;
  /** Every run except filler events, in order of start time */
  events_by_time: Array<PrintableScheduleRun>;
  /** Each room's schedule */
  rooms: Array<PrintableRoomSchedule>;
  /** Volunteer events, with who signed up for each shift */
  volunteer_events: Array<PrintableVolunteerEvent>;
};


/** The data for a convention's printable reports */
export type PrintableReportsAttendeeArgs = {
  userConProfileId: Scalars['ID']['input'];
};


/** The data for a convention's printable reports */
export type PrintableReportsAttendees_PaginatedArgs = {
  page?: InputMaybe<Scalars['Int']['input']>;
  per_page?: InputMaybe<Scalars['Int']['input']>;
};

/** A room and everything scheduled in it */
export type PrintableRoomSchedule = {
  __typename: 'PrintableRoomSchedule';
  /** The ID of the room */
  id: Scalars['ID']['output'];
  /** The name of the room */
  name?: Maybe<Scalars['String']['output']>;
  /** The runs in this room, in order of start time */
  runs: Array<PrintableScheduleRun>;
};

/** A run, as listed on a printable schedule */
export type PrintableScheduleRun = {
  __typename: 'PrintableScheduleRun';
  /** When the run ends */
  ends_at: Scalars['Date']['output'];
  /** The title of the event */
  event_title: Scalars['String']['output'];
  /** The ID of the run */
  id: Scalars['ID']['output'];
  /** The rooms the run takes place in */
  rooms: Array<Room>;
  /** When the run starts */
  starts_at: Scalars['Date']['output'];
  /** The suffix distinguishing this run from the event's other runs */
  title_suffix?: Maybe<Scalars['String']['output']>;
};

/** A volunteer event and its shifts */
export type PrintableVolunteerEvent = {
  __typename: 'PrintableVolunteerEvent';
  /** The ID of the event */
  id: Scalars['ID']['output'];
  /** The shifts, in order of start time */
  runs: Array<PrintableVolunteerRun>;
  /** The title of the event */
  title: Scalars['String']['output'];
};

/** A volunteer shift and who signed up for it */
export type PrintableVolunteerRun = {
  __typename: 'PrintableVolunteerRun';
  /** Whether anyone has ever signed up for this shift */
  has_signups: Scalars['Boolean']['output'];
  /** The ID of the run */
  id: Scalars['ID']['output'];
  /** The names of those occupying a slot, sorted */
  signup_names: Array<Scalars['String']['output']>;
  /** When the shift starts */
  starts_at: Scalars['Date']['output'];
};

/** A product available for purchase at a convention */
export type Product = {
  __typename: 'Product';
  /** Whether this product is currently available for purchase */
  available: Scalars['Boolean']['output'];
  /** The raw Liquid template for the clickwrap agreement */
  clickwrap_agreement?: Maybe<Scalars['String']['output']>;
  /** The rendered HTML of the clickwrap agreement */
  clickwrap_agreement_html?: Maybe<Scalars['String']['output']>;
  /** The convention this product belongs to */
  convention: Convention;
  /** A description of the product in Liquid template format */
  description?: Maybe<Scalars['String']['output']>;
  /** The rendered HTML description of the product */
  description_html?: Maybe<Scalars['String']['output']>;
  /** The unique identifier for this product */
  id: Scalars['ID']['output'];
  /** The product image attachment */
  image?: Maybe<ActiveStorageAttachment>;
  /**
   * The URL of the product image
   * @deprecated Please use the image field instead.
   */
  image_url?: Maybe<Scalars['String']['output']>;
  /** The name of the product */
  name: Scalars['String']['output'];
  /** The quantities of this product ordered, grouped by order status */
  order_quantities_by_status: Array<OrderQuantityByStatus>;
  /** The accepted payment options for this product */
  payment_options: Array<Scalars['String']['output']>;
  /** The pricing structure for this product */
  pricing_structure: PricingStructure;
  /** The variants available for this product */
  product_variants: Array<ProductVariant>;
  /** The ticket type this product provides, if any */
  provides_ticket_type?: Maybe<TicketType>;
};

export type ProductInput = {
  available?: InputMaybe<Scalars['Boolean']['input']>;
  clickwrapAgreement?: InputMaybe<Scalars['String']['input']>;
  deleteVariantIds?: InputMaybe<Array<Scalars['ID']['input']>>;
  description?: InputMaybe<Scalars['String']['input']>;
  image?: InputMaybe<Scalars['Upload']['input']>;
  name?: InputMaybe<Scalars['String']['input']>;
  payment_options?: InputMaybe<Array<Scalars['String']['input']>>;
  pricing_structure?: InputMaybe<PricingStructureInput>;
  product_variants?: InputMaybe<Array<ProductVariantInput>>;
  providesTicketTypeId?: InputMaybe<Scalars['ID']['input']>;
};

/** One of the options a product comes in, such as a shirt size */
export type ProductVariant = {
  __typename: 'ProductVariant';
  /** A description of this variant */
  description?: Maybe<Scalars['String']['output']>;
  /** The description, rendered as HTML */
  description_html?: Maybe<Scalars['String']['output']>;
  /** The ID of this product variant */
  id: Scalars['ID']['output'];
  /** A picture of this variant */
  image?: Maybe<ActiveStorageAttachment>;
  /**
   * The URL of the picture of this variant
   * @deprecated Please use the image field instead.
   */
  image_url?: Maybe<Scalars['String']['output']>;
  /** The name of this variant */
  name: Scalars['String']['output'];
  /** How many of this variant have been ordered, grouped by order status */
  order_quantities_by_status: Array<OrderQuantityByStatus>;
  /** The pricing for this variant, if it differs from the product's */
  override_pricing_structure?: Maybe<PricingStructure>;
  /** Where this variant appears among the product's variants */
  position?: Maybe<Scalars['Int']['output']>;
  /** The product this is a variant of */
  product: Product;
};

export type ProductVariantInput = {
  description?: InputMaybe<Scalars['String']['input']>;
  id?: InputMaybe<Scalars['ID']['input']>;
  image?: InputMaybe<Scalars['Upload']['input']>;
  name?: InputMaybe<Scalars['String']['input']>;
  override_pricing_structure?: InputMaybe<PricingStructureInput>;
};

/** Autogenerated input type of ProvideEventTicket */
export type ProvideEventTicketInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the event. */
  eventId?: InputMaybe<Scalars['ID']['input']>;
  /** The ID of the ticket type. */
  ticketTypeId?: InputMaybe<Scalars['ID']['input']>;
  /** The ID of the user profile. */
  userConProfileId?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of ProvideEventTicket. */
export type ProvideEventTicketPayload = {
  __typename: 'ProvideEventTicketPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The ticket that this mutation affected. */
  ticket: Ticket;
};

/** The root query type for the Intercode GraphQL API. */
export type Query = {
  __typename: 'Query';
  /**
   * If there is a CMS partial on the root site called `account_form_text`, renders it to HTML
   * and returns the result. Otherwise, returns null.
   *
   * This is used by the "update your account" pages as a way to clarify that your account is
   * shared between multiple conventions.
   * @deprecated Please use the blockPartial field of CmsParent instead.
   */
  accountFormContentHtml?: Maybe<Scalars['String']['output']>;
  /**
   * If the current user is an assumed identity (using the "become user" feature), this returns
   * the actual profile of the signed-in account. If not, returns null.
   */
  assumedIdentityFromProfile?: Maybe<UserConProfile>;
  /**
   * Returns the CMS parent object associated with a given domain name. In a
   * convention domain, this is the `Convention` itself. Otherwise, it's the `RootSite`.
   */
  cmsParentByDomain: CmsParent;
  /**
   * Returns the CMS parent object associated with the domain name of this HTTP request. In a
   * convention domain, this is the `Convention` itself. Otherwise, it's the `RootSite`.
   */
  cmsParentByRequestHost: CmsParent;
  /** Returns the convention associated with a specified domain name. */
  conventionByDomain: Convention;
  /** Finds a convention by ID. If a matching one can't be found, the request will error out. */
  conventionById: Convention;
  /**
   * Returns the convention associated with the current OAuth sign-in flow, if any. Parses the
   * `redirect_uri` from the stored OAuth return URL in the session to determine which convention
   * the user is signing into. Useful on the root-domain sign-in page where
   * `conventionByRequestHostIfPresent` returns null.
   */
  conventionByOauthReturnIfPresent?: Maybe<Convention>;
  /**
   * Returns the convention associated with the domain name of this HTTP request. If one is not
   * present, the request will error out. (For a version that will return null instead of
   * erroring out, use `conventionByRequestHostIfPresent`.)
   */
  conventionByRequestHost: Convention;
  /**
   * Returns the convention associated with the domain name of this HTTP request. If one is not
   * present, returns null.
   */
  conventionByRequestHostIfPresent?: Maybe<Convention>;
  /**
   * Returns a paginated list of conventions. See PaginationInterface for details on how to use
   * paginated lists, and ConventionFiltersInput for filters you can use here.
   */
  conventions_paginated: ConventionsPagination;
  /**
   * Returns the ability object for the current user's permissions, or an ability object for an
   * anonymous user if no user is currently signed in.
   */
  currentAbility: Ability;
  /** Returns the currently signed-in user. If no user is signed in, returns null. */
  currentUser?: Maybe<User>;
  /** Returns the default currency for this site */
  defaultCurrencyCode: Scalars['String']['output'];
  /** Returns a global email route by ID. */
  email_route: EmailRoute;
  /**
   * Returns a paginated list of the _global_ email routes configured in Intercode.
   * (Convention-specific email routing is controlled via that convention's StaffPositions.)
   */
  email_routes_paginated: EmailRoutesPagination;
  /**
   * Returns whether or not this instance of Intercode has any third-party OAuth2 applications
   * set up. If not, the UI will not show the "Authorized Applications" menu item to users.
   */
  hasOauthApplications: Scalars['Boolean']['output'];
  /**
   * Returns the authorized OAuth applications for the current user. If no user is signed in,
   * returns null.
   */
  myAuthorizedApplications: Array<AuthorizedApplication>;
  /** Returns a list of all notification events that are available in this instance of Intercode. */
  notificationEvents: Array<NotificationEvent>;
  /**
   * Returns the OAuth application initiating the current sign-in flow, if any. Parses the
   * `client_id` from the stored OAuth return URL in the session or params to identify which
   * application the user is signing in to use.
   */
  oauthApplicationByCurrentRequest?: Maybe<AuthorizedApplication>;
  /**
   * Given a set of valid OAuth query parameters for the `/oauth/authorize` endpoint, returns a
   * JSON object containing the necessary data for rendering the pre-authorization screen that
   * checks if you want to allow an application to access Intercode on your behalf.
   *
   * This essentially emulates the JSON behavior of
   * [Doorkeeper](https://github.com/doorkeeper-gem/doorkeeper)'s API-only mode if you go to
   * `/oauth/authorize` with query parameters. The only reason this query exists, rather than
   * simply having clients actually call `/oauth/authorize`, is that we're running Doorkeeper
   * in regular mode so that we can get the server-rendered HTML admin views.
   *
   * When we've implemented our own admin screens for OAuth
   * (see [this Github issue](https://github.com/neinteractiveliterature/intercode/issues/2740)),
   * this query will be deprecated.
   */
  oauthPreAuth: Scalars['Json']['output'];
  /** Returns all OAuth2 applications registered in this Intercode instance (site admin only). */
  oauth_applications: Array<OAuthApplication>;
  /** Returns all organizations in the database. */
  organizations: Array<Organization>;
  /** Returns the singleton RootSite object, which is a CMS parent. */
  rootSite: RootSite;
  /** Returns a list of all supported currency codes */
  supportedCurrencyCodes: Array<Scalars['String']['output']>;
  /** Finds a user by ID. If there is no user with that ID, errors out. */
  user: User;
  /** Finds up to 25 users by ID. If any of the IDs don't match an existing user, errors out. */
  users: Array<User>;
  /**
   * Returns a paginated list of users. See PaginationInterface for details on how to use
   * paginated lists, and UserFiltersInput for filters you can use here.
   */
  users_paginated: UsersPagination;
};


/** The root query type for the Intercode GraphQL API. */
export type QueryCmsParentByDomainArgs = {
  domain: Scalars['String']['input'];
};


/** The root query type for the Intercode GraphQL API. */
export type QueryConventionByDomainArgs = {
  domain: Scalars['String']['input'];
};


/** The root query type for the Intercode GraphQL API. */
export type QueryConventionByIdArgs = {
  id?: InputMaybe<Scalars['ID']['input']>;
};


/** The root query type for the Intercode GraphQL API. */
export type QueryConventions_PaginatedArgs = {
  filters?: InputMaybe<ConventionFiltersInput>;
  page?: InputMaybe<Scalars['Int']['input']>;
  per_page?: InputMaybe<Scalars['Int']['input']>;
  sort?: InputMaybe<Array<SortInput>>;
};


/** The root query type for the Intercode GraphQL API. */
export type QueryEmail_RouteArgs = {
  id: Scalars['ID']['input'];
};


/** The root query type for the Intercode GraphQL API. */
export type QueryEmail_Routes_PaginatedArgs = {
  filters?: InputMaybe<EmailRouteFiltersInput>;
  page?: InputMaybe<Scalars['Int']['input']>;
  per_page?: InputMaybe<Scalars['Int']['input']>;
  sort?: InputMaybe<Array<SortInput>>;
};


/** The root query type for the Intercode GraphQL API. */
export type QueryOauthPreAuthArgs = {
  queryParams: Scalars['Json']['input'];
};


/** The root query type for the Intercode GraphQL API. */
export type QueryUserArgs = {
  id?: InputMaybe<Scalars['ID']['input']>;
};


/** The root query type for the Intercode GraphQL API. */
export type QueryUsersArgs = {
  ids?: InputMaybe<Array<Scalars['ID']['input']>>;
};


/** The root query type for the Intercode GraphQL API. */
export type QueryUsers_PaginatedArgs = {
  filters?: InputMaybe<UserFiltersInput>;
  page?: InputMaybe<Scalars['Int']['input']>;
  per_page?: InputMaybe<Scalars['Int']['input']>;
  sort?: InputMaybe<Array<SortInput>>;
};

/** A record of a decision the ranked choice automation made while processing a signup round. */
export type RankedChoiceDecision = {
  __typename: 'RankedChoiceDecision';
  /** The time this RankedChoiceDecision was created. */
  created_at: Scalars['Date']['output'];
  /** The decision the algorithm made. */
  decision: RankedChoiceDecisionValue;
  /** Any additional data the algorithm attached to this decision record. */
  extra?: Maybe<Scalars['JSON']['output']>;
  /** The ID of this decision record. */
  id: Scalars['ID']['output'];
  /** The reason for this decision, if any. */
  reason?: Maybe<RankedChoiceDecisionReason>;
  /** The signup that resulted from this decision, if any. */
  signup?: Maybe<Signup>;
  /** The choice that was being processed when this decision was made, if any. */
  signup_ranked_choice?: Maybe<SignupRankedChoice>;
  /** The signup request that resulted from this decision, if any. */
  signup_request?: Maybe<SignupRequest>;
  /** The signup round in which this decision was made. */
  signup_round: SignupRound;
  /** The run this ranked choice was attempting to sign up for. */
  target_run?: Maybe<Run>;
  /** The time this RankedChoiceDecision was last modified. */
  updated_at: Scalars['Date']['output'];
  /** The user profile this decision pertains to, if any. */
  user_con_profile?: Maybe<UserConProfile>;
};

/** Filters that can be applied to a paginated table of RankedChoiceDecisions. */
export type RankedChoiceDecisionFiltersInput = {
  /** Filter by the type of decision(s) that were made. */
  decision?: InputMaybe<Array<RankedChoiceDecisionValue>>;
  /** Filter by the title of the event the decisions pertained to. */
  event_title?: InputMaybe<Scalars['String']['input']>;
  /** Filter by the reason(s) for the decisions. */
  reason?: InputMaybe<Array<RankedChoiceDecisionReason>>;
  /** Filter by the name of the user profiles these decisions pertained to. */
  user_con_profile_name?: InputMaybe<Scalars['String']['input']>;
};

/** The reason the ranked choice automation algorithm made the decision it did when evaluating a particular choice. */
export enum RankedChoiceDecisionReason {
  /** This choice would conflict with an existing signup this user has */
  Conflict = 'CONFLICT',
  /** This event is full */
  Full = 'FULL',
  /** Tickets are required in this convention and this user doesn't have one */
  MissingTicket = 'MISSING_TICKET',
  /** This user already has the maximum number of allowed signups at this time */
  NoMoreSignupsAllowed = 'NO_MORE_SIGNUPS_ALLOWED',
  /** This user has no more pending ranked choices in their queue */
  NoPendingChoices = 'NO_PENDING_CHOICES',
  /** The user's personal constraints prohibit signing up for this event (in conjunction with their existing signups) */
  RankedChoiceUserConstraints = 'RANKED_CHOICE_USER_CONSTRAINTS',
  /** The user is a team member for this event and should sign up manually. */
  TeamMember = 'TEAM_MEMBER',
  /** The waitlist position the user would receive exceeds the cap they've set on this choice */
  WaitlistPositionCapExceeded = 'WAITLIST_POSITION_CAP_EXCEEDED'
}

/** The decision the ranked choice automation algorithm made when evaluating a particular choice. */
export enum RankedChoiceDecisionValue {
  /** Sign the user up for the chosen event */
  Signup = 'SIGNUP',
  /** Skip this choice but continue evaluating this user's ranked choices */
  SkipChoice = 'SKIP_CHOICE',
  /** Skip all remaining choices for this user */
  SkipUser = 'SKIP_USER',
  /** Sign the user up in the waitlist for the chosen event */
  Waitlist = 'WAITLIST'
}

/** A paginated table of RankedChoiceDecisions. */
export type RankedChoiceDecisionsPagination = PaginationInterface & {
  __typename: 'RankedChoiceDecisionsPagination';
  /** The number of the page currently being returned in this query */
  current_page: Scalars['Int']['output'];
  /** The results on this page */
  entries: Array<RankedChoiceDecision>;
  /** The number of items per page currently being returned in this query */
  per_page: Scalars['Int']['output'];
  /** The total number of items in the paginated list (across all pages) */
  total_entries: Scalars['Int']['output'];
  /** The total number of pages in the paginated list */
  total_pages: Scalars['Int']['output'];
};

/** An action to take if a user can't be signed up for any of their ranked choices during a signup round */
export enum RankedChoiceFallbackAction {
  None = 'NONE',
  RandomSignup = 'RANDOM_SIGNUP',
  Waitlist = 'WAITLIST'
}

/** An order to execute ranked-choice signup rounds in. */
export enum RankedChoiceOrder {
  /** In lottery number order, lowest number first */
  Asc = 'ASC',
  /** In lottery number order, lowest number first, then highest, then lowest, etc. */
  AscSerpentine = 'ASC_SERPENTINE',
  /** In lottery number order, highest number first */
  Desc = 'DESC',
  /** In lottery number order, highest number first, then lowest, then highest, etc. */
  DescSerpentine = 'DESC_SERPENTINE'
}

/**
 * A user-defined constraint on how many events the ranked choice algorithm should sign them up for.  This can be
 * time-bounded, and a user can have as many or as few of these as they like.
 */
export type RankedChoiceUserConstraint = {
  __typename: 'RankedChoiceUserConstraint';
  /** When this constraint was created. */
  created_at: Scalars['Date']['output'];
  /**
   * The time at which this constraint stops applying (non-inclusive).  If null, this constraint is unbounded on the
   * finish side.
   */
  finish?: Maybe<Scalars['Date']['output']>;
  /** The ID of this constraint. */
  id: Scalars['ID']['output'];
  /** The maximum number of counted signups to be allowed in the timespan described by this constraint. */
  maximum_signups: Scalars['Int']['output'];
  /**
   * The time at which this constraint starts applying (inclusive).  If null, this constraint is unbounded on the
   * start side.
   */
  start?: Maybe<Scalars['Date']['output']>;
  /** The last time this constraint was modified. */
  updated_at: Scalars['Date']['output'];
  /** The user this constraint applies to. */
  user_con_profile: UserConProfile;
};

/**
 * A user-defined constraint on how many events the ranked choice algorithm should sign them up for.  This can be
 * time-bounded, and a user can have as many or as few of these as they like.
 */
export type RankedChoiceUserConstraintInput = {
  /**
   * The time at which this constraint stops applying (non-inclusive).  If null, this constraint is unbounded on the
   * finish side.
   */
  finish?: InputMaybe<Scalars['Date']['input']>;
  /** The maximum number of counted signups to be allowed in the timespan described by this constraint. */
  maximumSignups?: InputMaybe<Scalars['Int']['input']>;
  /**
   * The time at which this constraint starts applying (inclusive).  If null, this constraint is unbounded on the
   * start side.
   */
  start?: InputMaybe<Scalars['Date']['input']>;
};

/** Autogenerated input type of RateEvent */
export type RateEventInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the event. */
  eventId?: InputMaybe<Scalars['ID']['input']>;
  /** The rating to give. */
  rating: Scalars['Int']['input'];
};

/** Autogenerated return type of RateEvent. */
export type RateEventPayload = {
  __typename: 'RateEventPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The event that this mutation affected. */
  event: Event;
};

export enum ReceiveSignupEmail {
  /** Receive email for all signup activity */
  AllSignups = 'ALL_SIGNUPS',
  /** Do not receive signup email */
  No = 'NO',
  /** Receive email for signup activity affecting confirmed signups */
  NonWaitlistSignups = 'NON_WAITLIST_SIGNUPS'
}

export enum RefundStatus {
  /** A refund was requested, but the charge had already been refunded */
  AlreadyRefunded = 'ALREADY_REFUNDED',
  /** No refund was attempted */
  NotRefunded = 'NOT_REFUNDED',
  /** A refund was successfully provided */
  Refunded = 'REFUNDED'
}

/** Autogenerated input type of RegenerateOAuthApplicationSecret */
export type RegenerateOAuthApplicationSecretInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the OAuth2 application. */
  id: Scalars['ID']['input'];
};

/** Autogenerated return type of RegenerateOAuthApplicationSecret. */
export type RegenerateOAuthApplicationSecretPayload = {
  __typename: 'RegenerateOAuthApplicationSecretPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The OAuth2 application with a newly generated secret. */
  oauth_application: OAuthApplication;
  /** The new plaintext client secret. Store it now; it will not be shown again. */
  secret: Scalars['String']['output'];
};

/**
 * A registration policy describes how signups for an event will work.  A registration policy consists of a set of
 * buckets, each of which holds space for signups.  Additionally, the registration policy contains a few other options
 * that can be set that affect the behavior of signups as a whole for this event.
 *
 * For more on registration policies, [see the signups documentation](https://intercode.interactiveliterature.org/docs/concepts/signups).
 */
export type RegistrationPolicy = {
  __typename: 'RegistrationPolicy';
  /** The buckets in this registration policy. */
  buckets: Array<RegistrationPolicyBucket>;
  /** If true, no-preference signups in this event cannot be moved once their bucket has been assigned. */
  freeze_no_preference_buckets: Scalars['Boolean']['output'];
  /** The sum of minimum slots across all counted buckets. */
  minimum_slots?: Maybe<Scalars['Int']['output']>;
  /** The sum of minimum slots across all buckets, including not-counted buckets. */
  minimum_slots_including_not_counted?: Maybe<Scalars['Int']['output']>;
  /** Does this registration policy include only not-counted buckets? */
  only_uncounted?: Maybe<Scalars['Boolean']['output']>;
  /** The sum of preferred slots across all counted buckets. */
  preferred_slots?: Maybe<Scalars['Int']['output']>;
  /** The sum of preferred slots across all buckets, including not-counted buckets. */
  preferred_slots_including_not_counted?: Maybe<Scalars['Int']['output']>;
  /** If true, no-preference signups will not be allowed for this event. */
  prevent_no_preference_signups: Scalars['Boolean']['output'];
  /**
   * Does this event have an effectively-limited number of slots?
   *
   * The logic for this is more complex than it might first appear.  An event's slots are effectively unlimited if it
   * either:
   *
   * - Has a counted + unlimited bucket
   * - Has a not-counted + unlimited bucket, and no counted buckets
   *
   * Therefore, this will be true if both of the above conditions are false.
   */
  slots_limited?: Maybe<Scalars['Boolean']['output']>;
  /** The sum of total slots across all counted buckets. */
  total_slots?: Maybe<Scalars['Int']['output']>;
  /** The sum of total slots across all buckets, including not-counted buckets. */
  total_slots_including_not_counted?: Maybe<Scalars['Int']['output']>;
};

/** A bucket that a run's signups can be placed into as part of a registration policy */
export type RegistrationPolicyBucket = {
  __typename: 'RegistrationPolicyBucket';
  /** Whether or not this is a "flex" bucket ("anything" is a legacy term for "flex") */
  anything: Scalars['Boolean']['output'];
  /** A long-form description for the bucket */
  description?: Maybe<Scalars['String']['output']>;
  /** Whether or not to allow other attendees to see that a person is in this bucket in the signup summary page */
  expose_attendees: Scalars['Boolean']['output'];
  /** The ID of this bucket */
  id: Scalars['ID']['output'];
  /**
   * The unique string identifier for this bucket
   * @deprecated Use id instead
   */
  key: Scalars['String']['output'];
  /** The minimum number of attendees needed for this bucket */
  minimum_slots?: Maybe<Scalars['Int']['output']>;
  /** The name of this bucket */
  name: Scalars['String']['output'];
  /**
   * If true, attendees in this bucket are not counted towards total attendees for runs of this event, and this
   * event will not count towards their maximum event signups allowed
   */
  not_counted: Scalars['Boolean']['output'];
  /** The preferred number of attendees for this bucket */
  preferred_slots?: Maybe<Scalars['Int']['output']>;
  /** Whether or not the number of attendees is limited in this bucket */
  slots_limited: Scalars['Boolean']['output'];
  /** The maximum number of attendees this bucket can accept */
  total_slots?: Maybe<Scalars['Int']['output']>;
};

/** Autogenerated input type of RejectSignupRequest */
export type RejectSignupRequestInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the signup request to reject. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of RejectSignupRequest. */
export type RejectSignupRequestPayload = {
  __typename: 'RejectSignupRequestPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The signup request that was rejected. */
  signup_request: SignupRequest;
};

/** Autogenerated input type of RenameCmsFile */
export type RenameCmsFileInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The new filename. */
  filename: Scalars['String']['input'];
  /** The ID of the CMS file to rename. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of RenameCmsFile. */
export type RenameCmsFilePayload = {
  __typename: 'RenameCmsFilePayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The cms file that was renamed. */
  cms_file: CmsFile;
};

/** Autogenerated input type of RerunModeratedRankedChoiceSignupRound */
export type RerunModeratedRankedChoiceSignupRoundInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the SignupRound to rerun. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of RerunModeratedRankedChoiceSignupRound. */
export type RerunModeratedRankedChoiceSignupRoundPayload = {
  __typename: 'RerunModeratedRankedChoiceSignupRoundPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The SignupRound after being rerun. */
  signup_round: SignupRound;
};

/** Autogenerated input type of RestoreDroppedEvent */
export type RestoreDroppedEventInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the restore dropped event to use. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of RestoreDroppedEvent. */
export type RestoreDroppedEventPayload = {
  __typename: 'RestoreDroppedEventPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The event that this mutation affected. */
  event: Event;
};

/** Autogenerated input type of RevokeAuthorizedApplication */
export type RevokeAuthorizedApplicationInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  uid: Scalars['ID']['input'];
};

/** Autogenerated return type of RevokeAuthorizedApplication. */
export type RevokeAuthorizedApplicationPayload = {
  __typename: 'RevokeAuthorizedApplicationPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
};

/** A place where runs can be scheduled */
export type Room = {
  __typename: 'Room';
  /** The ID of this room */
  id: Scalars['ID']['output'];
  /** The name of this room */
  name?: Maybe<Scalars['String']['output']>;
  /** The runs scheduled in this room */
  runs: Array<Run>;
};

export type RoomInput = {
  name?: InputMaybe<Scalars['String']['input']>;
};

/** The root site, which hosts global CMS content and authentication pages. */
export type RootSite = CmsParent & {
  __typename: 'RootSite';
  /** CMS layout used for authentication pages. */
  auth_layout?: Maybe<CmsLayout>;
  /** Returns the content block partial for the given content block name */
  blockPartial?: Maybe<CmsPartial>;
  /**
   * Finds a CMS content group by ID within the domain name of this HTTP request. If there is no
   * CMS content group with that ID, or the CMS content group is associated with a different
   * domain name, errors out.
   */
  cmsContentGroup: CmsContentGroup;
  /** Returns all CMS content groups within the current domain. */
  cmsContentGroups: Array<CmsContentGroup>;
  /** Returns all CMS files within the current domain. */
  cmsFiles: Array<CmsFile>;
  /** Returns all CMS GraphQL queries within the current domain. */
  cmsGraphqlQueries: Array<CmsGraphqlQuery>;
  /** Returns all CMS layouts within the current domain. */
  cmsLayouts: Array<CmsLayout>;
  /** Returns all CMS navigation items within the current domain. */
  cmsNavigationItems: Array<CmsNavigationItem>;
  /**
   * Finds a CMS page within the domain name of this HTTP request. Exactly one of the three
   * optional arguments (`id`, `slug`, and `rootPage`) must be specified. These each represent a
   * different way of finding a page. If the desired page can't be found within the current
   * domain name, errors out.
   */
  cmsPage: Page;
  /** Returns all CMS pages within the current domain. */
  cmsPages: Array<Page>;
  /** Returns all CMS partials within the current domain. */
  cmsPartials: Array<CmsPartial>;
  /** Returns all CMS variables within the current domain. */
  cmsVariables: Array<CmsVariable>;
  /** Returns the default CMS layout used in this domain. */
  defaultLayout: CmsLayout;
  /**
   * Returns the CMS layout to be used for a particular URL path within the current domain. (This
   * will be the page-specific layout if the URL corresponds to a page with a layout override, or
   * the default layout for the domain otherwise.)
   */
  effectiveCmsLayout: CmsLayout;
  /** Does a full-text search within this domain. */
  fullTextSearch: SearchResult;
  /** The hostname of the root site. */
  host: Scalars['String']['output'];
  /** A fixed identifier for the singleton root site. */
  id: Scalars['ID']['output'];
  /**
   * Returns all the Liquid assigns for regular CMS page rendering in the current domain name.
   * This is a combination of globally-accessible Liquid assigns and domain-specific user-defined
   * CMS variables.
   */
  liquidAssigns: Array<LiquidAssign>;
  /** Given a Liquid text string, renders it to HTML and returns the result. */
  previewLiquid: Scalars['String']['output'];
  /** Given a Markdown text string, renders it to HTML and returns the result. */
  previewMarkdown: Scalars['String']['output'];
  /** The CMS page used for the root path (/) of this domain. */
  rootPage: Page;
  /** The display name shown in the navigation bar. */
  site_name: Scalars['String']['output'];
  /**
   * Finds CMS content by partial name, case-insensitive, within the current domain's CMS content.
   * For example, in a convention that has a partial called `attendee_profile` and a page called
   * `info_for_attendees`, a search for `attendee` would return both of these.
   *
   * This query is always limited to a maximum of 10 results.
   */
  typeaheadSearchCmsContent: Array<CmsContent>;
  /** The base URL of the root site. */
  url: Scalars['String']['output'];
};


/** The root site, which hosts global CMS content and authentication pages. */
export type RootSiteBlockPartialArgs = {
  name: CmsPartialBlockName;
};


/** The root site, which hosts global CMS content and authentication pages. */
export type RootSiteCmsContentGroupArgs = {
  id: Scalars['ID']['input'];
};


/** The root site, which hosts global CMS content and authentication pages. */
export type RootSiteCmsPageArgs = {
  id?: InputMaybe<Scalars['ID']['input']>;
  rootPage?: InputMaybe<Scalars['Boolean']['input']>;
  slug?: InputMaybe<Scalars['String']['input']>;
};


/** The root site, which hosts global CMS content and authentication pages. */
export type RootSiteEffectiveCmsLayoutArgs = {
  path: Scalars['String']['input'];
};


/** The root site, which hosts global CMS content and authentication pages. */
export type RootSiteFullTextSearchArgs = {
  query: Scalars['String']['input'];
};


/** The root site, which hosts global CMS content and authentication pages. */
export type RootSitePreviewLiquidArgs = {
  content: Scalars['String']['input'];
};


/** The root site, which hosts global CMS content and authentication pages. */
export type RootSitePreviewMarkdownArgs = {
  eventId?: InputMaybe<Scalars['ID']['input']>;
  eventProposalId?: InputMaybe<Scalars['ID']['input']>;
  markdown: Scalars['String']['input'];
};


/** The root site, which hosts global CMS content and authentication pages. */
export type RootSiteTypeaheadSearchCmsContentArgs = {
  name?: InputMaybe<Scalars['String']['input']>;
};

/** Input type for updating root site settings. */
export type RootSiteInput = {
  /** ID of the CMS layout to use for authentication pages. */
  authLayoutId?: InputMaybe<Scalars['ID']['input']>;
  /** ID of the default CMS layout for pages. */
  defaultLayoutId?: InputMaybe<Scalars['ID']['input']>;
  /** ID of the root page. */
  rootPageId?: InputMaybe<Scalars['ID']['input']>;
  /** Display name shown in the navigation bar. */
  site_name?: InputMaybe<Scalars['String']['input']>;
};

/**
 * A run of an event within a convention. Events can have multiple runs of the course of a convention (with some
 * exceptions, such as conventions that use single_event site mode).
 */
export type Run = {
  __typename: 'Run';
  /** The number of confirmed signups in limited-signup buckets for this run */
  confirmed_limited_signup_count: Scalars['Int']['output'];
  /** The number of confirmed signups (regardless of bucket) for this run */
  confirmed_signup_count: Scalars['Int']['output'];
  /** Whether or not the current user is allowed to request a signup summary of this run */
  current_ability_can_signup_summary_run: Scalars['Boolean']['output'];
  /** The time at which this run finishes */
  ends_at: Scalars['Date']['output'];
  /** The event this is a run of */
  event: Event;
  /**
   * A GroupedSignupCounts object for this run, from which more detailed information about the number of signups can
   * be obtained (sliced in various ways).
   */
  grouped_signup_counts: Array<GroupedSignupCount>;
  /** The ID of this run */
  id: Scalars['ID']['output'];
  /** The current user's SignupRankedChoices for this Run */
  my_signup_ranked_choices: Array<SignupRankedChoice>;
  /** The current user's SignupRequests for this Run */
  my_signup_requests: Array<SignupRequest>;
  /** The current user's Signups for this Run */
  my_signups: Array<Signup>;
  /** The number of confirmed, but not counted signups for this run */
  not_counted_confirmed_signup_count: Scalars['Int']['output'];
  /** The number of non-counted signups for this run (regardless of confirmation status) */
  not_counted_signup_count: Scalars['Int']['output'];
  /** The names of all the rooms this run takes place in */
  room_names: Array<Scalars['String']['output']>;
  /** The rooms this run takes place in */
  rooms: Array<Room>;
  /** An optional, admin-only note to put on this run.  This note is not visible to most users. */
  schedule_note?: Maybe<Scalars['String']['output']>;
  signup_changes_paginated: SignupChangesPagination;
  /** @deprecated Please use grouped_signup_counts instead */
  signup_count_by_state_and_bucket_key_and_counted: Scalars['Json']['output'];
  /** The signups for this run */
  signups_paginated: SignupsPagination;
  /** The time at which this run starts */
  starts_at: Scalars['Date']['output'];
  /**
   * If present, Intercode will append this suffix string to this run whenever it appears in the UI.  This can be
   * used to disambiguate between multiple runs of the same event.
   */
  title_suffix?: Maybe<Scalars['String']['output']>;
  /** The number of signups currently on the waitlist for this run */
  waitlisted_signup_count: Scalars['Int']['output'];
};


/**
 * A run of an event within a convention. Events can have multiple runs of the course of a convention (with some
 * exceptions, such as conventions that use single_event site mode).
 */
export type RunSignup_Changes_PaginatedArgs = {
  filters?: InputMaybe<SignupChangeFiltersInput>;
  page?: InputMaybe<Scalars['Int']['input']>;
  per_page?: InputMaybe<Scalars['Int']['input']>;
  sort?: InputMaybe<Array<SortInput>>;
};


/**
 * A run of an event within a convention. Events can have multiple runs of the course of a convention (with some
 * exceptions, such as conventions that use single_event site mode).
 */
export type RunSignups_PaginatedArgs = {
  filters?: InputMaybe<SignupFiltersInput>;
  page?: InputMaybe<Scalars['Int']['input']>;
  per_page?: InputMaybe<Scalars['Int']['input']>;
  sort?: InputMaybe<Array<SortInput>>;
};

export type RunFiltersInput = {
  category?: InputMaybe<Array<InputMaybe<Scalars['Int']['input']>>>;
  form_items?: InputMaybe<Scalars['JSON']['input']>;
  my_rating?: InputMaybe<Array<Scalars['Int']['input']>>;
  title?: InputMaybe<Scalars['String']['input']>;
  title_prefix?: InputMaybe<Scalars['String']['input']>;
};

export type RunInput = {
  roomIds?: InputMaybe<Array<Scalars['ID']['input']>>;
  schedule_note?: InputMaybe<Scalars['String']['input']>;
  starts_at?: InputMaybe<Scalars['Date']['input']>;
  title_suffix?: InputMaybe<Scalars['String']['input']>;
};

/** One page of a longer list of results */
export type RunsPagination = PaginationInterface & {
  __typename: 'RunsPagination';
  /** The number of the page currently being returned in this query */
  current_page: Scalars['Int']['output'];
  /** The results on this page */
  entries: Array<Run>;
  /** The number of items per page currently being returned in this query */
  per_page: Scalars['Int']['output'];
  /** The total number of items in the paginated list (across all pages) */
  total_entries: Scalars['Int']['output'];
  /** The total number of pages in the paginated list */
  total_pages: Scalars['Int']['output'];
};

/** How many of a product were sold at a particular price */
export type SalesCountByProductAndPaymentAmount = {
  __typename: 'SalesCountByProductAndPaymentAmount';
  /** The number sold */
  count: Scalars['Int']['output'];
  /** The price paid for each */
  payment_amount: Money;
  /** The product that was sold */
  product: Product;
  /** The status of the orders counted */
  status: OrderStatus;
};

export type ScheduledMoneyValue = {
  __typename: 'ScheduledMoneyValue';
  timespans: Array<TimespanWithMoneyValue>;
};

export type ScheduledMoneyValueInput = {
  timespans: Array<TimespanWithMoneyValueInput>;
};

export type ScheduledValue = {
  __typename: 'ScheduledValue';
  timespans: Array<TimespanWithValue>;
};

export type ScheduledValueInput = {
  timespans: Array<TimespanWithValueInput>;
};

export enum SchedulingUi {
  Recurring = 'recurring',
  Regular = 'regular',
  SingleRun = 'single_run'
}

/** A paginated search result containing matching entries and total count */
export type SearchResult = {
  __typename: 'SearchResult';
  /** The results of the search */
  entries: Array<SearchResultEntry>;
  /** The total number of entries matching the search query */
  total_entries: Scalars['Int']['output'];
};

export type SearchResultEntry = {
  __typename: 'SearchResultEntry';
  highlight?: Maybe<Scalars['String']['output']>;
  model: SearchableModel;
  rank: Scalars['Float']['output'];
  title?: Maybe<Scalars['String']['output']>;
};

export type SearchableModel = Event | EventProposal | Page | UserConProfile;

/** Autogenerated input type of SendNotificationPreview */
export type SendNotificationPreviewInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** Whether to send the preview via email */
  email: Scalars['Boolean']['input'];
  /** The event key of the notification template to preview */
  event_key: NotificationEventKey;
  /** Whether to send the preview via SMS */
  sms: Scalars['Boolean']['input'];
};

/** Autogenerated return type of SendNotificationPreview. */
export type SendNotificationPreviewPayload = {
  __typename: 'SendNotificationPreviewPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
};

/** Autogenerated input type of SetCmsVariable */
export type SetCmsVariableInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The cms variable. */
  cms_variable: CmsVariableInput;
};

/** Autogenerated return type of SetCmsVariable. */
export type SetCmsVariablePayload = {
  __typename: 'SetCmsVariablePayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The cms variable that was set. */
  cms_variable: CmsVariable;
};

/** Autogenerated input type of SetConventionCanceled */
export type SetConventionCanceledInput = {
  /** Whether the convention is canceled. */
  canceled: Scalars['Boolean']['input'];
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the convention canceled to set. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of SetConventionCanceled. */
export type SetConventionCanceledPayload = {
  __typename: 'SetConventionCanceledPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The convention that was set. */
  convention: Convention;
};

/** Autogenerated input type of SetSignupRankedChoicePrioritizeWaitlist */
export type SetSignupRankedChoicePrioritizeWaitlistInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the SignupRankedChoice to update */
  id: Scalars['ID']['input'];
  /** Should this SignupRankedChoice prioritize itself for full events? */
  prioritizeWaitlist: Scalars['Boolean']['input'];
  /** Only prioritize waitlisting if the resulting position would be at or below this number. Null means no cap.  Only relevant when prioritize_waitlist is true. */
  waitlistPositionCap?: InputMaybe<Scalars['Int']['input']>;
};

/** Autogenerated return type of SetSignupRankedChoicePrioritizeWaitlist. */
export type SetSignupRankedChoicePrioritizeWaitlistPayload = {
  __typename: 'SetSignupRankedChoicePrioritizeWaitlistPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The SignupRankedChoice that has just been modified */
  signup_ranked_choice: SignupRankedChoice;
};

/** Autogenerated input type of SetupMyProfile */
export type SetupMyProfileInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
};

/** Autogenerated return type of SetupMyProfile. */
export type SetupMyProfilePayload = {
  __typename: 'SetupMyProfilePayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The created or existing profile. */
  my_profile: UserConProfile;
};

export enum ShowSchedule {
  Gms = 'gms',
  No = 'no',
  Priv = 'priv',
  Yes = 'yes'
}

/** A signup for a run of an event */
export type Signup = {
  __typename: 'Signup';
  /** Whether the signed-up attendee meets the event's age restrictions, if any */
  age_restrictions_check: Scalars['String']['output'];
  /** The bucket assigned to this signup */
  bucket?: Maybe<RegistrationPolicyBucket>;
  /**
   * The key of the bucket assigned to this signup
   * @deprecated Use bucket instead
   */
  bucket_key?: Maybe<Scalars['String']['output']>;
  /** The order in which this signup was made, among the attendee's other counted signups */
  choice?: Maybe<Scalars['Int']['output']>;
  /** Whether this signup counts towards the event's and attendee's signup totals */
  counted: Scalars['Boolean']['output'];
  /** When this signup was created */
  created_at: Scalars['Date']['output'];
  /** When this signup will expire, if it's being held temporarily */
  expires_at?: Maybe<Scalars['Date']['output']>;
  /** The ID of this signup */
  id: Scalars['ID']['output'];
  /** The bucket this signup requested, if any */
  requested_bucket?: Maybe<RegistrationPolicyBucket>;
  /**
   * The key of the bucket this signup requested, if any
   * @deprecated Use requestedBucket instead
   */
  requested_bucket_key?: Maybe<Scalars['String']['output']>;
  /** The run this signup is for */
  run: Run;
  /** The state of this signup */
  state: SignupState;
  /** When this signup was last updated */
  updated_at: Scalars['Date']['output'];
  /** The profile of the person who is signed up */
  user_con_profile: UserConProfile;
  /** This signup's position on the waitlist, if it's waitlisted */
  waitlist_position?: Maybe<Scalars['Int']['output']>;
};

/**
 * The automation behavior to use for event signups in a Convention.  Currently, we only support one type of
 * automated signups, the "ranked choice" behavior.  Conventions can also disable automation entirely using the
 * "none" value.
 */
export enum SignupAutomationMode {
  /** Signups are fully manual */
  None = 'none',
  /** Attendees make a ranked list of choices and the site attempts to give everyone what they want */
  RankedChoice = 'ranked_choice'
}

/** A record of a single change made to a signup, kept for audit purposes */
export type SignupChange = {
  __typename: 'SignupChange';
  /** What triggered this change */
  action: SignupChangeAction;
  /** The bucket assigned by this change */
  bucket?: Maybe<RegistrationPolicyBucket>;
  /**
   * The key of the bucket assigned by this change
   * @deprecated Use bucket or bucketName instead
   */
  bucket_key?: Maybe<Scalars['String']['output']>;
  /** The name of the bucket assigned by this change, as of when the change happened */
  bucket_name?: Maybe<Scalars['String']['output']>;
  /** Whether the signup counted towards totals after this change */
  counted: Scalars['Boolean']['output'];
  /** When this change happened */
  created_at: Scalars['Date']['output'];
  /** The ID of this change */
  id: Scalars['ID']['output'];
  /** The change that happened before this one, if any */
  previous_signup_change?: Maybe<SignupChange>;
  /** The run this signup change happened on */
  run: Run;
  /** The signup this change happened to */
  signup: Signup;
  /** The state of the signup after this change */
  state: SignupState;
  /** When this change was last updated */
  updated_at: Scalars['Date']['output'];
  /** The profile of the person whose signup changed */
  user_con_profile: UserConProfile;
};

/** The action taken that caused a signup to change. */
export enum SignupChangeAction {
  AcceptSignupRankedChoice = 'accept_signup_ranked_choice',
  AcceptSignupRequest = 'accept_signup_request',
  AdminCreateSignup = 'admin_create_signup',
  ChangeRegistrationPolicy = 'change_registration_policy',
  FreezeBucketAssignments = 'freeze_bucket_assignments',
  HoldExpired = 'hold_expired',
  SelfServiceSignup = 'self_service_signup',
  TicketPurchase = 'ticket_purchase',
  Unknown = 'unknown',
  VacancyFill = 'vacancy_fill',
  Withdraw = 'withdraw'
}

export type SignupChangeFiltersInput = {
  action?: InputMaybe<Array<Scalars['String']['input']>>;
  event_title?: InputMaybe<Scalars['String']['input']>;
  name?: InputMaybe<Scalars['String']['input']>;
};

/** One page of a longer list of results */
export type SignupChangesPagination = PaginationInterface & {
  __typename: 'SignupChangesPagination';
  /** The number of the page currently being returned in this query */
  current_page: Scalars['Int']['output'];
  /** The results on this page */
  entries: Array<SignupChange>;
  /** The number of items per page currently being returned in this query */
  per_page: Scalars['Int']['output'];
  /** The total number of items in the paginated list (across all pages) */
  total_entries: Scalars['Int']['output'];
  /** The total number of pages in the paginated list */
  total_pages: Scalars['Int']['output'];
};

/** The number of signups in one state */
export type SignupCountByState = {
  __typename: 'SignupCountByState';
  /** The number of signups */
  count: Scalars['Int']['output'];
  /** The state */
  state: SignupState;
};

export type SignupFiltersInput = {
  bucket?: InputMaybe<Array<Scalars['String']['input']>>;
  email?: InputMaybe<Scalars['String']['input']>;
  name?: InputMaybe<Scalars['String']['input']>;
  state?: InputMaybe<Array<Scalars['String']['input']>>;
};

export enum SignupMode {
  /** Attendees can request signups and signup changes but con staff must approve them */
  Moderated = 'moderated',
  /** Attendees can sign themselves up for events */
  SelfService = 'self_service'
}

/** The result of a signup being automatically moved from one state or bucket to another */
export type SignupMoveResult = {
  __typename: 'SignupMoveResult';
  /** The new bucket assigned to this signup */
  bucket?: Maybe<RegistrationPolicyBucket>;
  /**
   * The key of the new bucket assigned to this signup
   * @deprecated Use bucket instead
   */
  bucket_key?: Maybe<Scalars['String']['output']>;
  /** The previous bucket assigned to this signup */
  prev_bucket?: Maybe<RegistrationPolicyBucket>;
  /**
   * The key of the previous bucket assigned to this signup
   * @deprecated Use prevBucket instead
   */
  prev_bucket_key?: Maybe<Scalars['String']['output']>;
  /** The previous state of this signup */
  prev_state: SignupState;
  /** The signup that was moved */
  signup: Signup;
  /** The ID of the signup that was moved */
  signup_id: Scalars['Int']['output'];
  /** The new state of this signup */
  state: SignupState;
};

/**
 * In a ranked-choice signup convention, SignupRankedChoices are the items in a user's signup queue.  Users may have
 * as many of these as they like.  When SignupRounds open, Intercode will automatically attempt to sign users up for
 * the number of events they're allowed at this time based on their SignupRankedChoices.
 */
export type SignupRankedChoice = {
  __typename: 'SignupRankedChoice';
  /** The time this choice was added to the user's queue */
  created_at: Scalars['Date']['output'];
  /** The ID of this SignupRankedChoice */
  id: Scalars['ID']['output'];
  /**
   * If true, this ranked choice will prioritize itself even if the event is full (and therefore the attendee would
   * end up on the waitlist)
   */
  prioritize_waitlist: Scalars['Boolean']['output'];
  /** The priority of this choice (lower numbers are higher priority) */
  priority: Scalars['Int']['output'];
  /** All the automated decisions that have been made about this choice */
  ranked_choice_decisions: Array<RankedChoiceDecision>;
  /** The bucket that this choice is trying to sign up in (or null, if it's a no-preference signup) */
  requested_bucket?: Maybe<RegistrationPolicyBucket>;
  /**
   * The bucket that this choice is trying to sign up in (or null, if it's a no-preference signup)
   * @deprecated Use requestedBucket instead
   */
  requested_bucket_key?: Maybe<Scalars['String']['output']>;
  /** The resulting Signup from processing this choice, if it has been processed */
  result_signup?: Maybe<Signup>;
  /**
   * The resulting SignupRequest from processing this choice, if it has been processed (and is in a moderated-signup
   * convention)
   */
  result_signup_request?: Maybe<SignupRequest>;
  /** If this choice would be skipped if executed now, the reason why.  If it wouldn't, null. */
  simulated_skip_reason?: Maybe<SimulatedSkipReason>;
  /** The current processing state of this choice (e.g. pending, accepted) */
  state: SignupRankedChoiceState;
  /** The event run that this choice is trying to sign up for */
  target_run: Run;
  /** The last time this choice was modified */
  updated_at: Scalars['Date']['output'];
  /** The user who last updated this choice */
  updated_by: User;
  /** The user whose queue this choice is part of */
  user_con_profile: UserConProfile;
  /**
   * If set, this ranked choice will only prioritize waitlisting if the attendee would be at this position or lower
   * on the waitlist.  Only relevant when prioritize_waitlist is true.
   */
  waitlist_position_cap?: Maybe<Scalars['Int']['output']>;
};

/** The processing state of a SignupRankedChoice */
export enum SignupRankedChoiceState {
  /** We have not yet attempted to process this choice */
  Pending = 'pending',
  /** The attendee has had a signup request put in (see the result_signup_request field for the actual signup request) */
  Requested = 'requested',
  /** The attendee has been signed up (see the result_signup field for the actual signup) */
  SignedUp = 'signed_up',
  /** The attendee has been waitlisted (see the result_signup field for the actual signup) */
  Waitlisted = 'waitlisted'
}

/**
 * In a moderated-signup convention, SignupRequests are the queue of signups that users have asked to do.  Convention
 * staff can go through these requests and accept them (which produces a Signup) or reject them.
 */
export type SignupRequest = {
  __typename: 'SignupRequest';
  /** The time this request was put in */
  created_at: Scalars['Date']['output'];
  /** The ID of this SignupRequest */
  id: Scalars['ID']['output'];
  /**
   * The signup that this request is asking to replace (e.g. if the user is trying to leave a conflicting event).  If
   * this request is accepted, the replace_signup will be withdrawn.
   */
  replace_signup?: Maybe<Signup>;
  /** The bucket that this request is asking to sign up in (or null, if it's a no-preference signup) */
  requested_bucket?: Maybe<RegistrationPolicyBucket>;
  /**
   * The bucket that this request is asking to sign up in (or null, if it's a no-preference signup)
   * @deprecated Use requestedBucket instead
   */
  requested_bucket_key?: Maybe<Scalars['String']['output']>;
  /** The resulting Signup from accepting this request, if it has been accepted */
  result_signup?: Maybe<Signup>;
  /** The SignupRankedChoice this request resulted from, if any */
  signup_ranked_choice?: Maybe<SignupRankedChoice>;
  /** The current processing state of this request (e.g. pending, accepted, rejected) */
  state: SignupRequestState;
  /** The run the user would like to sign up for */
  target_run: Run;
  /** The last time this request was modified */
  updated_at: Scalars['Date']['output'];
  /** The last user who modified this request */
  updated_by: User;
  /** The user who made this request */
  user_con_profile: UserConProfile;
};

export type SignupRequestFiltersInput = {
  state?: InputMaybe<Array<SignupRequestState>>;
};

/** The processing state of a SignupRequest */
export enum SignupRequestState {
  /** The request has been accepted and the requester has been signed up (see the result_signup field for the actual signup) */
  Accepted = 'accepted',
  /** The request has not yet been reviewed by a moderator */
  Pending = 'pending',
  /** The request has been rejected and the requester has not been signed up */
  Rejected = 'rejected',
  /** The requester withdrew their request before it was accepted or rejected */
  Withdrawn = 'withdrawn'
}

/** One page of a longer list of results */
export type SignupRequestsPagination = PaginationInterface & {
  __typename: 'SignupRequestsPagination';
  /** The number of the page currently being returned in this query */
  current_page: Scalars['Int']['output'];
  /** The results on this page */
  entries: Array<SignupRequest>;
  /** The number of items per page currently being returned in this query */
  per_page: Scalars['Int']['output'];
  /** The total number of items in the paginated list (across all pages) */
  total_entries: Scalars['Int']['output'];
  /** The total number of pages in the paginated list */
  total_pages: Scalars['Int']['output'];
};

/**
 * A round of signups in a particular convention.  This represents a range of time in which a certain number of
 * signups is allowed.
 *
 * In conventions that use automated signups (e.g. ranked-choice signups), signup rounds are used as triggers for
 * signup automation.
 */
export type SignupRound = {
  __typename: 'SignupRound';
  /** The action to take when this signup round opens. */
  automation_action?: Maybe<SignupRoundAutomationAction>;
  /** The convention this SignupRound is in. */
  convention: Convention;
  /** When this SignupRound was first created. */
  created_at: Scalars['Date']['output'];
  /**
   * In conventions that use automated signups, when this SignupRound was executed.  If it has not been executed yet,
   * this will be null.
   */
  executed_at?: Maybe<Scalars['Date']['output']>;
  /** The ID of this SignupRound. */
  id: Scalars['ID']['output'];
  /**
   * Either "not_yet", "not_now", "unlimited", or a string representation of a number.  This is the maximum number of
   * signups allowed during this SignupRound.
   */
  maximum_event_signups: Scalars['String']['output'];
  ranked_choice_decisions_paginated: RankedChoiceDecisionsPagination;
  /** In ranked-choice signup conventions, the order to use for executing users' ranked choices in this round. */
  ranked_choice_order?: Maybe<RankedChoiceOrder>;
  /**
   * If true, the automation will reassign random lottery numbers to all attendees in the convention before
   * executing this signup round.
   */
  rerandomize_lottery_numbers: Scalars['Boolean']['output'];
  /** When this SignupRound starts. */
  start?: Maybe<Scalars['Date']['output']>;
  /** When this SignupRound was last modified. */
  updated_at: Scalars['Date']['output'];
};


/**
 * A round of signups in a particular convention.  This represents a range of time in which a certain number of
 * signups is allowed.
 *
 * In conventions that use automated signups (e.g. ranked-choice signups), signup rounds are used as triggers for
 * signup automation.
 */
export type SignupRoundRanked_Choice_Decisions_PaginatedArgs = {
  filters?: InputMaybe<RankedChoiceDecisionFiltersInput>;
  page?: InputMaybe<Scalars['Int']['input']>;
  per_page?: InputMaybe<Scalars['Int']['input']>;
  sort?: InputMaybe<Array<SortInput>>;
};

/** An action to take when a signup round opens. */
export enum SignupRoundAutomationAction {
  /** Execute any pending ranked choices as allowed by this signup round */
  ExecuteRankedChoice = 'EXECUTE_RANKED_CHOICE'
}

/** An input for creating or modifying SignupRounds. */
export type SignupRoundInput = {
  /** The action to take when this signup round opens. */
  automation_action?: InputMaybe<SignupRoundAutomationAction>;
  /** The maximum number of signups allowed during this signup round */
  maximum_event_signups?: InputMaybe<Scalars['String']['input']>;
  /** For ranked-choice conventions, the order to execute signup choices in */
  ranked_choice_order?: InputMaybe<RankedChoiceOrder>;
  /** If true, the automation will reassign random lottery numbers to all attendees before executing this round */
  rerandomize_lottery_numbers?: InputMaybe<Scalars['Boolean']['input']>;
  /** The time that this signup round starts */
  start?: InputMaybe<Scalars['Date']['input']>;
};

export enum SignupState {
  /** Attendee's spot is confirmed */
  Confirmed = 'confirmed',
  /** Attendee's spot is held temporarily while the attendee finishes paying for their ticket */
  TicketPurchaseHold = 'ticket_purchase_hold',
  /** Attendee is on the waitlist for this event and may be pulled in automatically */
  Waitlisted = 'waitlisted',
  /** Attendee has withdrawn from this event (and this signup is no longer valid) */
  Withdrawn = 'withdrawn'
}

/** One page of a longer list of results */
export type SignupsPagination = PaginationInterface & {
  __typename: 'SignupsPagination';
  /** The number of the page currently being returned in this query */
  current_page: Scalars['Int']['output'];
  /** The results on this page */
  entries: Array<Signup>;
  /** The number of items per page currently being returned in this query */
  per_page: Scalars['Int']['output'];
  /** The total number of items in the paginated list (across all pages) */
  total_entries: Scalars['Int']['output'];
  /** The total number of pages in the paginated list */
  total_pages: Scalars['Int']['output'];
};

/** If a SignupRankedChoice would be skipped if executed now, the reason why it would be skipped. */
export type SimulatedSkipReason = {
  __typename: 'SimulatedSkipReason';
  /** Any additional data the attached to this skip. */
  extra: Scalars['JSON']['output'];
  /** The reason this choice would be skipped, if any. */
  reason: RankedChoiceDecisionReason;
};

export enum SiteMode {
  /** Site behaves as a convention with multiple events */
  Convention = 'convention',
  /** Site behaves as a series of standalone events */
  EventSeries = 'event_series',
  /** Site behaves as a single standalone event */
  SingleEvent = 'single_event'
}

/** Autogenerated input type of SortCmsNavigationItems */
export type SortCmsNavigationItemsInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The items, in their new order. */
  sort_items: Array<UpdateCmsNavigationItemInput>;
};

/** Autogenerated return type of SortCmsNavigationItems. */
export type SortCmsNavigationItemsPayload = {
  __typename: 'SortCmsNavigationItemsPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The CMS navigation items, in their new order. */
  navigation_items: Array<CmsNavigationItem>;
};

/**
 * A description of a field to sort a result set by. This is typically used in pagination
 * fields to specify how the results should be ordered.
 */
export type SortInput = {
  /**
   * If true, the field will be sorted in descending order. If false, it will be sorted in
   * ascending order.
   */
  desc: Scalars['Boolean']['input'];
  /** The name of the field to sort by. */
  field: Scalars['String']['input'];
};

/** A staff role at a convention, which can grant permissions and receive email */
export type StaffPosition = {
  __typename: 'StaffPosition';
  /** Addresses copied on email sent to this position */
  cc_addresses: Array<Scalars['String']['output']>;
  /** The email address for this position */
  email?: Maybe<Scalars['String']['output']>;
  /** Other addresses that also reach this position */
  email_aliases: Array<Scalars['String']['output']>;
  /** The ID of this staff position */
  id: Scalars['ID']['output'];
  /** The name of this position */
  name: Scalars['String']['output'];
  /** The permissions this position grants */
  permissions: Array<Permission>;
  /** The people who hold this position */
  user_con_profiles: Array<UserConProfile>;
  /** Whether this position is shown publicly */
  visible?: Maybe<Scalars['Boolean']['output']>;
};

export type StaffPositionInput = {
  cc_addresses?: InputMaybe<Array<Scalars['String']['input']>>;
  email?: InputMaybe<Scalars['String']['input']>;
  email_aliases?: InputMaybe<Array<Scalars['String']['input']>>;
  name?: InputMaybe<Scalars['String']['input']>;
  userConProfileIds?: InputMaybe<Array<Scalars['ID']['input']>>;
  visible?: InputMaybe<Scalars['Boolean']['input']>;
};

/** A Stripe account that receives payments for a convention */
export type StripeAccount = {
  __typename: 'StripeAccount';
  /** A link for setting up the account on Stripe */
  account_onboarding_link: Scalars['String']['output'];
  /** Whether the account can accept charges */
  charges_enabled: Scalars['Boolean']['output'];
  /** Whether the account holder has submitted their details to Stripe */
  details_submitted: Scalars['Boolean']['output'];
  /** The name of the account as shown in Stripe */
  display_name?: Maybe<Scalars['String']['output']>;
  /** The email address of the account */
  email?: Maybe<Scalars['String']['output']>;
  /** The ID of this Stripe account */
  id: Scalars['ID']['output'];
};


/** A Stripe account that receives payments for a convention */
export type StripeAccountAccount_Onboarding_LinkArgs = {
  base_url: Scalars['String']['input'];
};

/** Autogenerated input type of SubmitEventProposal */
export type SubmitEventProposalInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the submit event proposal to use. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of SubmitEventProposal. */
export type SubmitEventProposalPayload = {
  __typename: 'SubmitEventProposalPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The event proposal that this mutation affected. */
  event_proposal: EventProposal;
};

/** Autogenerated input type of SubmitOrder */
export type SubmitOrderInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the order to submit. */
  id?: InputMaybe<Scalars['ID']['input']>;
  /** The ID of the Stripe PaymentIntent to use for payment, if applicable. */
  payment_intent_id?: InputMaybe<Scalars['String']['input']>;
  /** The payment mode to use for submitting this order. */
  payment_mode: PaymentMode;
};

/** Autogenerated return type of SubmitOrder. */
export type SubmitOrderPayload = {
  __typename: 'SubmitOrderPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The order after successful submission. */
  order: Order;
};

/** A person who is part of the team running an event */
export type TeamMember = {
  __typename: 'TeamMember';
  /** Whether to list this person publicly as part of the team */
  display_team_member: Scalars['Boolean']['output'];
  /** This person's email address, if you are signed in */
  email?: Maybe<Scalars['String']['output']>;
  /** The event this person is on the team of */
  event: Event;
  /** The ID of this team member */
  id: Scalars['ID']['output'];
  /** Whether this person gets email from the convention about the event */
  receive_con_email: Scalars['Boolean']['output'];
  /** Which signup notifications this person gets by email */
  receive_signup_email: ReceiveSignupEmail;
  /** Whether to show this person's email address on the event page */
  show_email: Scalars['Boolean']['output'];
  /** The profile of this team member */
  user_con_profile: UserConProfile;
};

export type TeamMemberInput = {
  display_team_member?: InputMaybe<Scalars['Boolean']['input']>;
  receive_con_email?: InputMaybe<Scalars['Boolean']['input']>;
  receive_signup_email?: InputMaybe<ReceiveSignupEmail>;
  show_email?: InputMaybe<Scalars['Boolean']['input']>;
};

/** A person's admission to a convention */
export type Ticket = {
  __typename: 'Ticket';
  /** The convention this ticket is for */
  convention: Convention;
  /** When this ticket was created */
  created_at: Scalars['Date']['output'];
  /** The ID of this ticket */
  id: Scalars['ID']['output'];
  /** The purchase that created this ticket, if it was bought */
  order_entry?: Maybe<OrderEntry>;
  /** The event that provided this ticket, if one did */
  provided_by_event?: Maybe<Event>;
  /** The run this ticket is for, if it is for a particular run */
  run?: Maybe<Run>;
  /** The kind of ticket this is */
  ticket_type: TicketType;
  /** When this ticket was last updated */
  updated_at: Scalars['Date']['output'];
  /** The person this ticket belongs to */
  user_con_profile: UserConProfile;
};

/** How many tickets of a type were sold at a particular price */
export type TicketCountByTypeAndPaymentAmount = {
  __typename: 'TicketCountByTypeAndPaymentAmount';
  /** The number of tickets */
  count: Scalars['Int']['output'];
  /** The price paid for each */
  payment_amount: Money;
  /** The kind of ticket */
  ticket_type: TicketType;
};

export type TicketInput = {
  providedByEventId?: InputMaybe<Scalars['ID']['input']>;
  ticketTypeId?: InputMaybe<Scalars['ID']['input']>;
};

export enum TicketMode {
  /** Tickets are neither sold nor required in this convention */
  Disabled = 'disabled',
  /** A valid ticket is required to sign up for events in this convention */
  RequiredForSignup = 'required_for_signup',
  /** Each event in this convention sells tickets separately */
  TicketPerEvent = 'ticket_per_event'
}

/** A kind of ticket that can be held for a convention or event */
export type TicketType = {
  __typename: 'TicketType';
  /** Whether holders can sign up for events */
  allows_event_signups: Scalars['Boolean']['output'];
  /** The convention this ticket type belongs to, if it isn't specific to an event */
  convention?: Maybe<Convention>;
  /** Whether these tickets count against the convention's attendance limit */
  counts_towards_convention_maximum: Scalars['Boolean']['output'];
  /** A human-readable description of this ticket type */
  description?: Maybe<Scalars['String']['output']>;
  /** The event this ticket type belongs to, if it is specific to one */
  event?: Maybe<Event>;
  /** The ID of this ticket type */
  id: Scalars['ID']['output'];
  /** How many of these tickets an event can provide to its team members */
  maximum_event_provided_tickets: Scalars['Int']['output'];
  /** The identifier-style name of this ticket type */
  name: Scalars['String']['output'];
  /** The convention or event this ticket type belongs to */
  parent: TicketTypeParent;
  /** The products that sell this type of ticket */
  providing_products: Array<Product>;
};


/** A kind of ticket that can be held for a convention or event */
export type TicketTypeMaximum_Event_Provided_TicketsArgs = {
  eventId?: InputMaybe<Scalars['ID']['input']>;
};

export type TicketTypeInput = {
  allows_event_signups?: InputMaybe<Scalars['Boolean']['input']>;
  counts_towards_convention_maximum?: InputMaybe<Scalars['Boolean']['input']>;
  description?: InputMaybe<Scalars['String']['input']>;
  maximum_event_provided_tickets?: InputMaybe<Scalars['Int']['input']>;
  name?: InputMaybe<Scalars['String']['input']>;
  pricing_schedule?: InputMaybe<ScheduledMoneyValueInput>;
  publicly_available?: InputMaybe<Scalars['Boolean']['input']>;
};

export type TicketTypeParent = Convention | Event;

export type TimespanWithMoneyValue = {
  __typename: 'TimespanWithMoneyValue';
  finish?: Maybe<Scalars['Date']['output']>;
  start?: Maybe<Scalars['Date']['output']>;
  value: Money;
};

export type TimespanWithMoneyValueInput = {
  finish?: InputMaybe<Scalars['Date']['input']>;
  start?: InputMaybe<Scalars['Date']['input']>;
  value: MoneyInput;
};

export type TimespanWithValue = {
  __typename: 'TimespanWithValue';
  finish?: Maybe<Scalars['Date']['output']>;
  start?: Maybe<Scalars['Date']['output']>;
  value: Scalars['String']['output'];
};

export type TimespanWithValueInput = {
  finish?: InputMaybe<Scalars['Date']['input']>;
  start?: InputMaybe<Scalars['Date']['input']>;
  string_value?: InputMaybe<Scalars['String']['input']>;
};

export enum TimezoneMode {
  /** Display dates and times using convention’s local time zone */
  ConventionLocal = 'convention_local',
  /** Display dates and times using user’s local time zone */
  UserLocal = 'user_local'
}

/** Autogenerated input type of TransitionEventProposal */
export type TransitionEventProposalInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** If true, drop the event as well. */
  drop_event?: InputMaybe<Scalars['Boolean']['input']>;
  /** The ID of the transition event proposal to use. */
  id?: InputMaybe<Scalars['ID']['input']>;
  /** The status to transition to. */
  status: Scalars['String']['input'];
};

/** Autogenerated return type of TransitionEventProposal. */
export type TransitionEventProposalPayload = {
  __typename: 'TransitionEventProposalPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The event proposal that this mutation affected. */
  event_proposal: EventProposal;
};

/** Autogenerated input type of UpdateCmsContentGroup */
export type UpdateCmsContentGroupInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The cms content group to update. */
  cms_content_group: CmsContentGroupInput;
  /** Permissions to grant. */
  grant_permissions?: InputMaybe<Array<PermissionInput>>;
  /** The ID of the CMS content group to update. */
  id?: InputMaybe<Scalars['ID']['input']>;
  /** Permissions to revoke. */
  revoke_permissions?: InputMaybe<Array<PermissionInput>>;
};

/** Autogenerated return type of UpdateCmsContentGroup. */
export type UpdateCmsContentGroupPayload = {
  __typename: 'UpdateCmsContentGroupPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The cms content group that was updated. */
  cms_content_group: CmsContentGroup;
};

/** Autogenerated input type of UpdateCmsGraphqlQuery */
export type UpdateCmsGraphqlQueryInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the CMS graphql query to update. */
  id?: InputMaybe<Scalars['ID']['input']>;
  /** The new attributes for the query. */
  query: CmsGraphqlQueryInput;
};

/** Autogenerated return type of UpdateCmsGraphqlQuery. */
export type UpdateCmsGraphqlQueryPayload = {
  __typename: 'UpdateCmsGraphqlQueryPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The root query, for refetching data after this change. */
  query: CmsGraphqlQuery;
};

/** Autogenerated input type of UpdateCmsLayout */
export type UpdateCmsLayoutInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The cms layout to update. */
  cms_layout: CmsLayoutInput;
  /** The ID of the CMS layout to update. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of UpdateCmsLayout. */
export type UpdateCmsLayoutPayload = {
  __typename: 'UpdateCmsLayoutPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The cms layout that was updated. */
  cms_layout: CmsLayout;
};

/** Autogenerated input type of UpdateCmsNavigationItem */
export type UpdateCmsNavigationItemInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The cms navigation item to update. */
  cms_navigation_item?: InputMaybe<CmsNavigationItemInput>;
  /** The ID of the CMS navigation item to update. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of UpdateCmsNavigationItem. */
export type UpdateCmsNavigationItemPayload = {
  __typename: 'UpdateCmsNavigationItemPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The cms navigation item that was updated. */
  cms_navigation_item: CmsNavigationItem;
};

/** Autogenerated input type of UpdateCmsPartial */
export type UpdateCmsPartialInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The cms partial to update. */
  cms_partial: CmsPartialInput;
  /** The ID of the CMS partial to update. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of UpdateCmsPartial. */
export type UpdateCmsPartialPayload = {
  __typename: 'UpdateCmsPartialPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The cms partial that was updated. */
  cms_partial: CmsPartial;
};

/** Autogenerated input type of UpdateConvention */
export type UpdateConventionInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The new attributes for the convention. */
  convention: ConventionInput;
  /** The ID of the convention to update. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of UpdateConvention. */
export type UpdateConventionPayload = {
  __typename: 'UpdateConventionPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The convention that was updated. */
  convention: Convention;
};

/** Autogenerated input type of UpdateCoupon */
export type UpdateCouponInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The new attributes for the coupon. */
  coupon: CouponInput;
  /** The ID of the coupon to update. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of UpdateCoupon. */
export type UpdateCouponPayload = {
  __typename: 'UpdateCouponPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The coupon that was updated. */
  coupon: Coupon;
};

/** Autogenerated input type of UpdateDepartment */
export type UpdateDepartmentInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The new attributes for the department. */
  department: DepartmentInput;
  /** The ID of the department to update. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of UpdateDepartment. */
export type UpdateDepartmentPayload = {
  __typename: 'UpdateDepartmentPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The department that was updated. */
  department: Department;
};

/** Autogenerated input type of UpdateEmailRoute */
export type UpdateEmailRouteInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The new attributes for the email route. */
  email_route: EmailRouteInput;
  /** The ID of the email route to update. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of UpdateEmailRoute. */
export type UpdateEmailRoutePayload = {
  __typename: 'UpdateEmailRoutePayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The email route that was updated. */
  email_route: EmailRoute;
};

/** Autogenerated input type of UpdateEventAdminNotes */
export type UpdateEventAdminNotesInput = {
  /** The admin notes to save. */
  admin_notes: Scalars['String']['input'];
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the event admin notes to update. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of UpdateEventAdminNotes. */
export type UpdateEventAdminNotesPayload = {
  __typename: 'UpdateEventAdminNotesPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The event that was updated. */
  event: Event;
};

/** Autogenerated input type of UpdateEventCategory */
export type UpdateEventCategoryInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The new attributes for the event category. */
  event_category: EventCategoryInput;
  /** The ID of the event category to update. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of UpdateEventCategory. */
export type UpdateEventCategoryPayload = {
  __typename: 'UpdateEventCategoryPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The event category that was updated. */
  event_category: EventCategory;
};

/** Autogenerated input type of UpdateEvent */
export type UpdateEventInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The event attributes to update */
  event?: InputMaybe<EventInput>;
  /** The ID of the event to update */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of UpdateEvent. */
export type UpdateEventPayload = {
  __typename: 'UpdateEventPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The updated event */
  event: Event;
};

/** Autogenerated input type of UpdateEventProposalAdminNotes */
export type UpdateEventProposalAdminNotesInput = {
  /** The admin notes to save. */
  admin_notes: Scalars['String']['input'];
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the event proposal admin notes to update. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of UpdateEventProposalAdminNotes. */
export type UpdateEventProposalAdminNotesPayload = {
  __typename: 'UpdateEventProposalAdminNotesPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The event proposal that was updated. */
  event_proposal: EventProposal;
};

/** Autogenerated input type of UpdateEventProposal */
export type UpdateEventProposalInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The event proposal attributes to update */
  event_proposal: EventProposalInput;
  /** The ID of the event proposal to update */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of UpdateEventProposal. */
export type UpdateEventProposalPayload = {
  __typename: 'UpdateEventProposalPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The updated event proposal */
  event_proposal: EventProposal;
};

/** Autogenerated input type of UpdateForm */
export type UpdateFormInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The new attributes for the form. */
  form: FormInput;
  /** The ID of the form to update. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated input type of UpdateFormItem */
export type UpdateFormItemInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The new attributes for the form item. */
  form_item: FormItemInput;
  /** The ID of the form item to update. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of UpdateFormItem. */
export type UpdateFormItemPayload = {
  __typename: 'UpdateFormItemPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The form item that was updated. */
  form_item: FormItem;
};

/** Autogenerated return type of UpdateForm. */
export type UpdateFormPayload = {
  __typename: 'UpdateFormPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The form that was updated. */
  form: Form;
};

/** Autogenerated input type of UpdateFormSection */
export type UpdateFormSectionInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The new attributes for the form section. */
  form_section: FormSectionInput;
  /** The ID of the form section to update. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of UpdateFormSection. */
export type UpdateFormSectionPayload = {
  __typename: 'UpdateFormSectionPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The form section that was updated. */
  form_section: FormSection;
};

/** Autogenerated input type of UpdateFormWithJSON */
export type UpdateFormWithJsonInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The form, as JSON. */
  form_json: Scalars['String']['input'];
  /** The ID of the form to update. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of UpdateFormWithJSON. */
export type UpdateFormWithJsonPayload = {
  __typename: 'UpdateFormWithJSONPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The form that was updated. */
  form: Form;
};

/** Autogenerated input type of UpdateMaximumEventProvidedTicketsOverride */
export type UpdateMaximumEventProvidedTicketsOverrideInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the maximum event provided tickets override to update. */
  id?: InputMaybe<Scalars['ID']['input']>;
  /** The number of tickets the event may provide. */
  override_value: Scalars['Int']['input'];
};

/** Autogenerated return type of UpdateMaximumEventProvidedTicketsOverride. */
export type UpdateMaximumEventProvidedTicketsOverridePayload = {
  __typename: 'UpdateMaximumEventProvidedTicketsOverridePayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The override that was updated. */
  maximum_event_provided_tickets_override: MaximumEventProvidedTicketsOverride;
};

/** Autogenerated input type of UpdateNotificationTemplate */
export type UpdateNotificationTemplateInput = {
  /** The destinations to add to the notification template */
  add_destinations?: InputMaybe<Array<NotificationDestinationInput>>;
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The event key of the notification template to update */
  event_key: NotificationEventKey;
  /** The new values for the notification template */
  notification_template: NotificationTemplateInput;
  /** The IDs of the destinations to remove from the notification template */
  remove_destination_ids?: InputMaybe<Array<Scalars['ID']['input']>>;
};

/** Autogenerated return type of UpdateNotificationTemplate. */
export type UpdateNotificationTemplatePayload = {
  __typename: 'UpdateNotificationTemplatePayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The updated notification template */
  notification_template: NotificationTemplate;
};

/** Autogenerated input type of UpdateOAuthApplication */
export type UpdateOAuthApplicationInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the OAuth2 application to update. */
  id: Scalars['ID']['input'];
  /** Updated attributes for the OAuth2 application. */
  oauth_application: OAuthApplicationInput;
};

/** Autogenerated return type of UpdateOAuthApplication. */
export type UpdateOAuthApplicationPayload = {
  __typename: 'UpdateOAuthApplicationPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The updated OAuth2 application. */
  oauth_application: OAuthApplication;
};

/** Autogenerated input type of UpdateOrderEntry */
export type UpdateOrderEntryInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the order entry to update. */
  id?: InputMaybe<Scalars['ID']['input']>;
  /** The new attributes for the order entry. */
  order_entry: OrderEntryInput;
};

/** Autogenerated return type of UpdateOrderEntry. */
export type UpdateOrderEntryPayload = {
  __typename: 'UpdateOrderEntryPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The order entry that was updated. */
  order_entry: OrderEntry;
};

/** Autogenerated input type of UpdateOrder */
export type UpdateOrderInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the order to update. */
  id?: InputMaybe<Scalars['ID']['input']>;
  /** The new attributes for the order. */
  order: OrderInput;
};

/** Autogenerated return type of UpdateOrder. */
export type UpdateOrderPayload = {
  __typename: 'UpdateOrderPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The order that was updated. */
  order: Order;
};

/** Autogenerated input type of UpdateOrganizationRole */
export type UpdateOrganizationRoleInput = {
  /** The IDs of users to add. */
  addUserIds?: InputMaybe<Array<Scalars['ID']['input']>>;
  /** Permissions to add. */
  add_permissions?: InputMaybe<Array<PermissionInput>>;
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the organization role to update. */
  id?: InputMaybe<Scalars['ID']['input']>;
  /** The new attributes for the organization role. */
  organization_role: OrganizationRoleInput;
  /** The IDs of permissions to remove. */
  removePermissionIds?: InputMaybe<Array<Scalars['ID']['input']>>;
  /** The IDs of users to remove. */
  removeUserIds?: InputMaybe<Array<Scalars['ID']['input']>>;
};

/** Autogenerated return type of UpdateOrganizationRole. */
export type UpdateOrganizationRolePayload = {
  __typename: 'UpdateOrganizationRolePayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The organization role that was updated. */
  organization_role: OrganizationRole;
};

/** Autogenerated input type of UpdatePage */
export type UpdatePageInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the page to update. */
  id?: InputMaybe<Scalars['ID']['input']>;
  /** The new attributes for the page. */
  page: PageInput;
};

/** Autogenerated return type of UpdatePage. */
export type UpdatePagePayload = {
  __typename: 'UpdatePagePayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The page that was updated. */
  page: Page;
};

/** Autogenerated input type of UpdateProduct */
export type UpdateProductInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the product to update. */
  id?: InputMaybe<Scalars['ID']['input']>;
  /** The new attributes for the product. */
  product: ProductInput;
};

/** Autogenerated return type of UpdateProduct. */
export type UpdateProductPayload = {
  __typename: 'UpdateProductPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The product that was updated. */
  product: Product;
};

/** Autogenerated input type of UpdateRankedChoiceUserConstraint */
export type UpdateRankedChoiceUserConstraintInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the constraint to update. */
  id: Scalars['ID']['input'];
  /** The updated values to use for this constraint. */
  rankedChoiceUserConstraint: RankedChoiceUserConstraintInput;
};

/** Autogenerated return type of UpdateRankedChoiceUserConstraint. */
export type UpdateRankedChoiceUserConstraintPayload = {
  __typename: 'UpdateRankedChoiceUserConstraintPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The constraint after being updated. */
  ranked_choice_user_constraint: RankedChoiceUserConstraint;
};

/** Autogenerated input type of UpdateRoom */
export type UpdateRoomInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the room to update. */
  id?: InputMaybe<Scalars['ID']['input']>;
  /** The new attributes for the room. */
  room: RoomInput;
};

/** Autogenerated return type of UpdateRoom. */
export type UpdateRoomPayload = {
  __typename: 'UpdateRoomPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The room that was updated. */
  room: Room;
};

/** Autogenerated input type of UpdateRootSite */
export type UpdateRootSiteInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The new attributes for the root site. */
  root_site: RootSiteInput;
};

/** Autogenerated return type of UpdateRootSite. */
export type UpdateRootSitePayload = {
  __typename: 'UpdateRootSitePayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The root site that was updated. */
  root_site: RootSite;
};

/** Autogenerated input type of UpdateRun */
export type UpdateRunInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the run to update. */
  id?: InputMaybe<Scalars['ID']['input']>;
  /** The new attributes for the run. */
  run: RunInput;
};

/** Autogenerated return type of UpdateRun. */
export type UpdateRunPayload = {
  __typename: 'UpdateRunPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The run that was updated. */
  run: Run;
};

/** Autogenerated input type of UpdateSignupBucket */
export type UpdateSignupBucketInput = {
  /** The bucket to move the signup into */
  bucketId?: InputMaybe<Scalars['ID']['input']>;
  /**
   * The bucket key to move the signup into
   * @deprecated Use bucketId instead
   */
  bucket_key?: InputMaybe<Scalars['String']['input']>;
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the signup to move */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of UpdateSignupBucket. */
export type UpdateSignupBucketPayload = {
  __typename: 'UpdateSignupBucketPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The updated signup */
  signup: Signup;
};

/** Autogenerated input type of UpdateSignupCounted */
export type UpdateSignupCountedInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** Whether the signup should count towards totals */
  counted: Scalars['Boolean']['input'];
  /** The ID of the signup to update */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of UpdateSignupCounted. */
export type UpdateSignupCountedPayload = {
  __typename: 'UpdateSignupCountedPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The updated signup */
  signup: Signup;
};

/** Autogenerated input type of UpdateSignupRankedChoicePriority */
export type UpdateSignupRankedChoicePriorityInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the SignupRankedChoice to update */
  id: Scalars['ID']['input'];
  /** The new priority to set the SignupRankedChoice to */
  priority: Scalars['Int']['input'];
};

/** Autogenerated return type of UpdateSignupRankedChoicePriority. */
export type UpdateSignupRankedChoicePriorityPayload = {
  __typename: 'UpdateSignupRankedChoicePriorityPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The SignupRankedChoice that has just been reprioritized */
  signup_ranked_choice: SignupRankedChoice;
};

/** Autogenerated input type of UpdateSignupRound */
export type UpdateSignupRoundInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the SignupRound to update */
  id: Scalars['ID']['input'];
  /** The new data to write to the SignupRound */
  signupRound: SignupRoundInput;
};

/** Autogenerated return type of UpdateSignupRound. */
export type UpdateSignupRoundPayload = {
  __typename: 'UpdateSignupRoundPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The SignupRound that has just been reprioritized */
  signup_round: SignupRound;
};

/** Autogenerated input type of UpdateStaffPosition */
export type UpdateStaffPositionInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the staff position to update. */
  id?: InputMaybe<Scalars['ID']['input']>;
  /** The new attributes for the staff position. */
  staff_position: StaffPositionInput;
};

/** Autogenerated return type of UpdateStaffPosition. */
export type UpdateStaffPositionPayload = {
  __typename: 'UpdateStaffPositionPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The staff position that was updated. */
  staff_position: StaffPosition;
};

/** Autogenerated input type of UpdateStaffPositionPermissions */
export type UpdateStaffPositionPermissionsInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** Permissions to grant. */
  grant_permissions: Array<PermissionInput>;
  /** Permissions to revoke. */
  revoke_permissions: Array<PermissionInput>;
  /** The ID of the staff position. */
  staffPositionId?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of UpdateStaffPositionPermissions. */
export type UpdateStaffPositionPermissionsPayload = {
  __typename: 'UpdateStaffPositionPermissionsPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The staff position that was updated. */
  staff_position: StaffPosition;
};

/** Autogenerated input type of UpdateTeamMember */
export type UpdateTeamMemberInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the team member to update. */
  id?: InputMaybe<Scalars['ID']['input']>;
  /** The new attributes for the team member. */
  team_member: TeamMemberInput;
};

/** Autogenerated return type of UpdateTeamMember. */
export type UpdateTeamMemberPayload = {
  __typename: 'UpdateTeamMemberPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The team member that was updated. */
  team_member: TeamMember;
};

/** Autogenerated input type of UpdateTicket */
export type UpdateTicketInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the ticket to update. */
  id?: InputMaybe<Scalars['ID']['input']>;
  /** The new attributes for the ticket. */
  ticket: TicketInput;
};

/** Autogenerated return type of UpdateTicket. */
export type UpdateTicketPayload = {
  __typename: 'UpdateTicketPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The ticket that was updated. */
  ticket: Ticket;
};

/** Autogenerated input type of UpdateTicketType */
export type UpdateTicketTypeInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the ticket type to update. */
  id?: InputMaybe<Scalars['ID']['input']>;
  /** The new attributes for the ticket type. */
  ticket_type: TicketTypeInput;
};

/** Autogenerated return type of UpdateTicketType. */
export type UpdateTicketTypePayload = {
  __typename: 'UpdateTicketTypePayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The ticket type that was updated. */
  ticket_type: TicketType;
};

/** Autogenerated input type of UpdateUserActivityAlert */
export type UpdateUserActivityAlertInput = {
  /** Notification destinations to add. */
  add_notification_destinations: Array<NotificationDestinationInput>;
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the user activity alert to update. */
  id?: InputMaybe<Scalars['ID']['input']>;
  /** The IDs of notification destinations to remove. */
  removeNotificationDestinationIds?: InputMaybe<Array<Scalars['ID']['input']>>;
  /** The new attributes for the user activity alert. */
  user_activity_alert: UserActivityAlertInput;
};

/** Autogenerated return type of UpdateUserActivityAlert. */
export type UpdateUserActivityAlertPayload = {
  __typename: 'UpdateUserActivityAlertPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The user activity alert that was updated. */
  user_activity_alert: UserActivityAlert;
};

/** Autogenerated input type of UpdateUserConProfile */
export type UpdateUserConProfileInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the user con profile to update. */
  id?: InputMaybe<Scalars['ID']['input']>;
  /** The new attributes for the user con profile. */
  user_con_profile: UserConProfileInput;
};

/** Autogenerated return type of UpdateUserConProfile. */
export type UpdateUserConProfilePayload = {
  __typename: 'UpdateUserConProfilePayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The user con profile that was updated. */
  user_con_profile: UserConProfile;
};

/**
 * A user on this instance of Intercode.  Users exist across all conventions.  For each convention a user has logged
 * into, they will have an attached UserConProfile.
 */
export type User = {
  __typename: 'User';
  /** The user's email address */
  email?: Maybe<Scalars['String']['output']>;
  /** The event proposals owned by this user */
  event_proposals: Array<EventProposal>;
  /** The user's first name */
  first_name?: Maybe<Scalars['String']['output']>;
  /** The unique ID of this user */
  id: Scalars['ID']['output'];
  /** The user's last name */
  last_name?: Maybe<Scalars['String']['output']>;
  /** The user's full name */
  name?: Maybe<Scalars['String']['output']>;
  /** The user's full name in Last, First format */
  name_inverted?: Maybe<Scalars['String']['output']>;
  /** The global privileges this user has across all conventions */
  privileges?: Maybe<Array<Scalars['String']['output']>>;
  /** All of the UserConProfiles owned by this user */
  user_con_profiles: Array<UserConProfile>;
};

/** A rule that notifies people about activity matching certain criteria */
export type UserActivityAlert = {
  __typename: 'UserActivityAlert';
  /** The convention this alert applies to */
  convention: Convention;
  /** The email address to watch for */
  email?: Maybe<Scalars['String']['output']>;
  /** The ID of this user activity alert */
  id: Scalars['ID']['output'];
  /** Who gets notified */
  notification_destinations: Array<NotificationDestination>;
  /** Part of a name to watch for */
  partial_name?: Maybe<Scalars['String']['output']>;
  /** Whether to alert when a matching person gets a ticket */
  trigger_on_ticket_create: Scalars['Boolean']['output'];
  /** Whether to alert when a matching person creates a profile */
  trigger_on_user_con_profile_create: Scalars['Boolean']['output'];
  /** The user to watch for */
  user?: Maybe<User>;
};

export type UserActivityAlertInput = {
  email?: InputMaybe<Scalars['String']['input']>;
  partial_name?: InputMaybe<Scalars['String']['input']>;
  trigger_on_ticket_create?: InputMaybe<Scalars['Boolean']['input']>;
  trigger_on_user_con_profile_create?: InputMaybe<Scalars['Boolean']['input']>;
  userId?: InputMaybe<Scalars['ID']['input']>;
};

/**
 * A UserConProfile is a user's profile in a particular convention web site.  Most convention-level objects are
 * attached to the UserConProfile (e.g. signups, event team memberships, staff positions, etc.).
 */
export type UserConProfile = {
  __typename: 'UserConProfile';
  /** This user profile's permission set. */
  ability?: Maybe<Ability>;
  /** Has this user accepted the clickwrap agreement for this convention (if it has one)? */
  accepted_clickwrap_agreement?: Maybe<Scalars['Boolean']['output']>;
  /** The street address portion of this profile's mailing address. */
  address?: Maybe<Scalars['String']['output']>;
  /** The bio to display for this user profile, in Markdown format. */
  bio?: Maybe<Scalars['String']['output']>;
  /** The bio to display for this user profile, rendered as HTML. */
  bio_html?: Maybe<Scalars['String']['output']>;
  /** If present, overrides the name to use for this user profile in their bio display. */
  bio_name?: Maybe<Scalars['String']['output']>;
  /** This user profile's date of birth. */
  birth_date?: Maybe<Scalars['Date']['output']>;
  /**
   * Is this user allowed to display a bio on the web site (e.g. because they're a convention staff member or an
   * event team member)?
   */
  can_have_bio: Scalars['Boolean']['output'];
  /** Does this user have permission to override the event-provided ticket thresholds in this convention? */
  can_override_maximum_event_provided_tickets: Scalars['Boolean']['output'];
  /** The city portion of this profile's mailing address. */
  city?: Maybe<Scalars['String']['output']>;
  /** The convention this profile is attached to. */
  convention: Convention;
  /** The country portion of this profile's mailing address. */
  country?: Maybe<Scalars['String']['output']>;
  /** If this profile has a pending order, returns that order. Otherwise, returns null. */
  current_pending_order?: Maybe<Order>;
  /** The role you have when reading this response, which decides which values you can see */
  current_user_form_item_viewer_role: FormItemRole;
  /** The role you have when changing this response, which decides which values you can edit */
  current_user_form_item_writer_role: FormItemRole;
  /** This user profile's email address. */
  email?: Maybe<Scalars['String']['output']>;
  /** This user profile's first name. */
  first_name: Scalars['String']['output'];
  /** The values of this form response, keyed by form item identifier */
  form_response_attrs_json?: Maybe<Scalars['Json']['output']>;
  /** The values of this form response, with Markdown values rendered as HTML */
  form_response_attrs_json_with_rendered_markdown?: Maybe<Scalars['Json']['output']>;
  /** Has this user enabled Gravatars for this profile? */
  gravatar_enabled: Scalars['Boolean']['output'];
  /** The URL of this profile's Gravatar. */
  gravatar_url: Scalars['String']['output'];
  /** The randomly-generated secret portion of the URL to use for fetching this profile's personal calendar. */
  ical_secret?: Maybe<Scalars['String']['output']>;
  /** The ID of this profile. */
  id: Scalars['ID']['output'];
  /** This user profile's last name. */
  last_name: Scalars['String']['output'];
  /** This profile's mobile phone number. */
  mobile_phone?: Maybe<Scalars['String']['output']>;
  /** This user profile's full name, including their nickname if present. */
  name: Scalars['String']['output'];
  /** This user profile's name in Last, First format. */
  name_inverted: Scalars['String']['output'];
  /** This user profile's full name, not including their nickname. */
  name_without_nickname: Scalars['String']['output'];
  /** Does this profile need to be updated by the user? */
  needs_update: Scalars['Boolean']['output'];
  /** This user profile's nickname. */
  nickname?: Maybe<Scalars['String']['output']>;
  /** A human-readable summary of all this profile's orders. */
  order_summary: Scalars['String']['output'];
  /** All the orders placed by this profile. */
  orders: Array<Order>;
  /**
   * If this user can't be signed up for any of their ranked choices, should the site waitlist them?
   * @deprecated Use ranked_choice_fallback_action instead
   */
  ranked_choice_allow_waitlist: Scalars['Boolean']['output'];
  /** If this user can't be signed up for any of their ranked choices, what should the site do? */
  ranked_choice_fallback_action: RankedChoiceFallbackAction;
  /** All the constraints this profile has placed on the number of ranked choice signups they want. */
  ranked_choice_user_constraints: Array<RankedChoiceUserConstraint>;
  /** Should this profile's bio use the nickname as part of their name? */
  show_nickname_in_bio?: Maybe<Scalars['Boolean']['output']>;
  /** The current constraints on signups for this user at this convention. */
  signup_constraints: UserSignupConstraints;
  /** This user's ranked choice list for signups. */
  signup_ranked_choices: Array<SignupRankedChoice>;
  /** All the signup requests made by this profile. */
  signup_requests: Array<SignupRequest>;
  /** All the event signups attached to this profile. */
  signups: Array<Signup>;
  /** Does this profile belong to a global site admin? */
  site_admin: Scalars['Boolean']['output'];
  /** All the staff positions this profile belongs to. */
  staff_positions: Array<StaffPosition>;
  /** The state portion of this profile's mailing address. */
  state?: Maybe<Scalars['String']['output']>;
  /** All the team memberships this profile is in. */
  team_members: Array<TeamMember>;
  /** This profile's convention ticket, if present. */
  ticket?: Maybe<Ticket>;
  /** The user account attached to this profile. */
  user?: Maybe<User>;
  /**
   * The ID of the user account this profile belongs to.
   *
   * This is a little bit of a weird thing to expose here; normally we'd just have people query for
   * User, but access to that object is restricted.  So if you need the user ID (e.g. to determine whether two profiles
   * are the same person) but you don't necessarily have access to the User account, you can use this field.
   */
  user_id: Scalars['ID']['output'];
  /** The ZIP portion of this profile's mailing address. */
  zipcode?: Maybe<Scalars['String']['output']>;
};


/**
 * A UserConProfile is a user's profile in a particular convention web site.  Most convention-level objects are
 * attached to the UserConProfile (e.g. signups, event team memberships, staff positions, etc.).
 */
export type UserConProfileForm_Response_Attrs_JsonArgs = {
  itemIdentifiers?: InputMaybe<Array<Scalars['String']['input']>>;
};


/**
 * A UserConProfile is a user's profile in a particular convention web site.  Most convention-level objects are
 * attached to the UserConProfile (e.g. signups, event team memberships, staff positions, etc.).
 */
export type UserConProfileForm_Response_Attrs_Json_With_Rendered_MarkdownArgs = {
  itemIdentifiers?: InputMaybe<Array<Scalars['String']['input']>>;
};

export type UserConProfileFiltersInput = {
  attending?: InputMaybe<Scalars['Boolean']['input']>;
  email?: InputMaybe<Scalars['String']['input']>;
  first_name?: InputMaybe<Scalars['String']['input']>;
  is_team_member?: InputMaybe<Scalars['Boolean']['input']>;
  last_name?: InputMaybe<Scalars['String']['input']>;
  name?: InputMaybe<Scalars['String']['input']>;
  payment_amount?: InputMaybe<Scalars['Float']['input']>;
  /** DEPRECATED. Privileges are deprecated in favor of permissions and staff positions */
  privileges?: InputMaybe<Array<Scalars['String']['input']>>;
  ticket?: InputMaybe<Array<Scalars['String']['input']>>;
  ticket_type?: InputMaybe<Array<Scalars['String']['input']>>;
};

/** An input for creating or modifying UserConProfiles. */
export type UserConProfileInput = {
  /** The street address portion of this profile's mailing address. */
  address?: InputMaybe<Scalars['String']['input']>;
  /** The time this user profile prefers to be called on the phone. */
  best_call_time?: InputMaybe<Scalars['String']['input']>;
  /** The bio to display for this user profile, in Markdown format. */
  bio?: InputMaybe<Scalars['String']['input']>;
  /** This user profile's date of birth. */
  birth_date?: InputMaybe<Scalars['Date']['input']>;
  /** The city portion of this profile's mailing address. */
  city?: InputMaybe<Scalars['String']['input']>;
  /** The country portion of this profile's mailing address. */
  country?: InputMaybe<Scalars['String']['input']>;
  /** This user profile's daytime phone number. */
  day_phone?: InputMaybe<Scalars['String']['input']>;
  /** This user profile's evening phone number. */
  evening_phone?: InputMaybe<Scalars['String']['input']>;
  /** This user profile's first name. */
  first_name?: InputMaybe<Scalars['String']['input']>;
  /**
   * An object in JSON format, where the keys are form fields on the UserConProfile form for this convention and the
   * values are the appropriate values to be set on those fields for this user profile.
   */
  form_response_attrs_json?: InputMaybe<Scalars['String']['input']>;
  /** Has this user enabled Gravatars for this profile? */
  gravatar_enabled?: InputMaybe<Scalars['Boolean']['input']>;
  /** This user profile's last name. */
  last_name?: InputMaybe<Scalars['String']['input']>;
  /** This user profile's nickname. */
  nickname?: InputMaybe<Scalars['String']['input']>;
  /** The method by which this user profile prefers the convention contact them. */
  preferred_contact?: InputMaybe<Scalars['String']['input']>;
  /** If this user can't be signed up for any of their ranked choices, what should the site do? */
  ranked_choice_fallback_action?: InputMaybe<RankedChoiceFallbackAction>;
  /** Should this profile's bio use the nickname as part of their name? */
  show_nickname_in_bio?: InputMaybe<Scalars['Boolean']['input']>;
  /** The state portion of this profile's mailing address. */
  state?: InputMaybe<Scalars['String']['input']>;
  /** The ZIP portion of this profile's mailing address. */
  zipcode?: InputMaybe<Scalars['String']['input']>;
};

/** One page of a longer list of results */
export type UserConProfilesPagination = PaginationInterface & {
  __typename: 'UserConProfilesPagination';
  /** The number of the page currently being returned in this query */
  current_page: Scalars['Int']['output'];
  /** The results on this page */
  entries: Array<UserConProfile>;
  /** The number of items per page currently being returned in this query */
  per_page: Scalars['Int']['output'];
  /** The total number of items in the paginated list (across all pages) */
  total_entries: Scalars['Int']['output'];
  /** The total number of pages in the paginated list */
  total_pages: Scalars['Int']['output'];
};

export type UserFiltersInput = {
  email?: InputMaybe<Scalars['String']['input']>;
  first_name?: InputMaybe<Scalars['String']['input']>;
  last_name?: InputMaybe<Scalars['String']['input']>;
  name?: InputMaybe<Scalars['String']['input']>;
  privileges?: InputMaybe<Array<Scalars['String']['input']>>;
};

/** The signup constraints on a user for a particular convention. */
export type UserSignupConstraints = {
  __typename: 'UserSignupConstraints';
  /** Is this user currently at their maximum allowed signups? */
  at_maximum_signups: Scalars['Boolean']['output'];
  /** The current number of counted signups for this user. */
  current_signup_count: Scalars['Int']['output'];
  /** The user profile these constraints describe. */
  user_con_profile: UserConProfile;
};

/** One page of a longer list of results */
export type UsersPagination = PaginationInterface & {
  __typename: 'UsersPagination';
  /** The number of the page currently being returned in this query */
  current_page: Scalars['Int']['output'];
  /** The results on this page */
  entries: Array<User>;
  /** The number of items per page currently being returned in this query */
  per_page: Scalars['Int']['output'];
  /** The total number of items in the paginated list (across all pages) */
  total_entries: Scalars['Int']['output'];
  /** The total number of pages in the paginated list */
  total_pages: Scalars['Int']['output'];
};

export type WinningUserConProfileInput = {
  conventionId?: InputMaybe<Scalars['ID']['input']>;
  userConProfileId?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated input type of WithdrawAllUserConProfileSignups */
export type WithdrawAllUserConProfileSignupsInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the user profile whose signups should be withdrawn. */
  userConProfileId?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of WithdrawAllUserConProfileSignups. */
export type WithdrawAllUserConProfileSignupsPayload = {
  __typename: 'WithdrawAllUserConProfileSignupsPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The user con profile that was withdrawn. */
  user_con_profile: UserConProfile;
};

/** Autogenerated input type of WithdrawMySignup */
export type WithdrawMySignupInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the run to use. */
  runId?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of WithdrawMySignup. */
export type WithdrawMySignupPayload = {
  __typename: 'WithdrawMySignupPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The signup that was withdrawn. */
  signup: Signup;
};

/** Autogenerated input type of WithdrawSignupRequest */
export type WithdrawSignupRequestInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the signup request to withdraw. */
  id?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of WithdrawSignupRequest. */
export type WithdrawSignupRequestPayload = {
  __typename: 'WithdrawSignupRequestPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The signup request that was withdrawn. */
  signup_request: SignupRequest;
};

/** Autogenerated input type of WithdrawUserSignup */
export type WithdrawUserSignupInput = {
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: InputMaybe<Scalars['String']['input']>;
  /** The ID of the run to use. */
  runId?: InputMaybe<Scalars['ID']['input']>;
  /** If true, don't send a confirmation notification. */
  suppress_confirmation?: InputMaybe<Scalars['Boolean']['input']>;
  /** If true, don't send notifications about this change. */
  suppress_notifications?: InputMaybe<Scalars['Boolean']['input']>;
  /** The ID of the user profile whose signup should be withdrawn. */
  userConProfileId?: InputMaybe<Scalars['ID']['input']>;
};

/** Autogenerated return type of WithdrawUserSignup. */
export type WithdrawUserSignupPayload = {
  __typename: 'WithdrawUserSignupPayload';
  /** A unique identifier for the client performing the mutation. */
  clientMutationId?: Maybe<Scalars['String']['output']>;
  /** The signup that was withdrawn. */
  signup: Signup;
};
