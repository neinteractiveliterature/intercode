# frozen_string_literal: true
# A signup round executes in a single transaction, which holds a lock on the profile of everyone it has processed until
# it commits.  Without this, an edit to someone's ranked choices would wait on that lock, tying up a web thread for as
# long as the round takes, so refuse it right away instead.
module RefusesEditsDuringSignupRounds
  private

  def refuse_during_signup_round!(convention)
    return unless convention.signup_automation_mode == "ranked_choice"
    return unless convention.signup_rounds.currently_due.any?

    raise GraphQL::ExecutionError, I18n.t("signups.errors.signup_round_in_progress")
  end
end
