# frozen_string_literal: true

module Types
  class SignupRoundType < Types::BaseObject
    description <<~MARKDOWN
      A round of signups in a particular convention.  This represents a range of time in which a certain number of
      signups is allowed.

      In conventions that use automated signups (e.g. ranked-choice signups), signup rounds are used as triggers for
      signup automation.
    MARKDOWN

    field :automation_action, Types::SignupRoundAutomationAction, null: true do
      description "The action to take when this signup round opens."
    end
    field :convention,
          Types::ConventionType,
          association_model: SignupRound,
          null: false,
          description: "The convention this SignupRound is in."
    field :created_at, Types::DateType, null: false, description: "When this SignupRound was first created."
    field :executed_at, Types::DateType do
      description <<~MARKDOWN
        In conventions that use automated signups, when this SignupRound was executed.  If it has not been executed yet,
        this will be null.
      MARKDOWN
    end
    field :id, ID, null: false, description: "The ID of this SignupRound."
    field :maximum_event_signups, String, null: false do
      description <<~MARKDOWN
        Either "not_yet", "not_now", "unlimited", or a string representation of a number.  This is the maximum number of
        signups allowed during this SignupRound.
      MARKDOWN
    end
    field :ranked_choice_order, Types::RankedChoiceOrder do
      description <<~MARKDOWN
        In ranked-choice signup conventions, the order to use for executing users' ranked choices in this round.
      MARKDOWN
    end
    field :rerandomize_lottery_numbers, Boolean, null: false, camelize: false do
      description <<~MARKDOWN
        If true, the automation will reassign random lottery numbers to all attendees in the convention before
        executing this signup round.
      MARKDOWN
    end
    field :start, Types::DateType, description: "When this SignupRound starts."
    field :updated_at, Types::DateType, null: false, description: "When this SignupRound was last modified."

    pagination_field :ranked_choice_decisions_paginated,
                     Types::RankedChoiceDecisionsPaginationType,
                     Types::RankedChoiceDecisionFiltersInputType,
                     null: false

    each_resolver :ranked_choice_decisions_paginated do |record, context, **args|
      Tables::RankedChoiceDecisionsTableResultsPresenter.for_signup_round(
        signup_round: record,
        pundit_user: context[:pundit_user],
        filters: args[:filters].to_h,
        sort: args[:sort]
      ).paginate(page: args[:page], per_page: args[:per_page])
    end
  end
end
