-- Puts a ranked choice convention back to where it was just before its first signup round, and schedules that round
-- again. script/reset_staging_signup_rounds runs this; pass :domain and :hours (until round 1).
--
-- Everything created since the first round first started is treated as the result of the rounds, or of what people did
-- after them: signups (except team members'), ranked choices and ranked choice limits. What people changed or deleted
-- since then on older records can't be brought back; load a fresh copy of production for that.

BEGIN;
SET LOCAL client_min_messages = warning;
SET LOCAL search_path = public;

CREATE TEMP TABLE reset_convention ON COMMIT DROP AS
  SELECT id, :'hours'::numeric AS hours FROM conventions
  WHERE domain = :'domain' AND signup_automation_mode = 'ranked_choice' AND signup_mode = 'self_service';

CREATE TEMP TABLE reset_cutoff (cutoff timestamp NOT NULL) ON COMMIT DROP;

-- The first run overwrites round 1's start, so it records the original on the schema, where a rerun can find it.
-- Loading a fresh copy drops the schema, and the record with it.
DO $$
DECLARE
  convention bigint := (SELECT id FROM reset_convention);
  recorded text := obj_description('public'::regnamespace);
  prefix text;
  found timestamp;
BEGIN
  IF convention IS NULL THEN
    RAISE EXCEPTION 'No self-service ranked choice convention has that domain';
  END IF;

  prefix := 'signup rounds reset for convention ' || convention || ', originally starting ';
  IF starts_with(recorded, prefix) THEN
    found := substr(recorded, length(prefix) + 1)::timestamp;
  ELSE
    SELECT min(start) INTO found FROM signup_rounds WHERE convention_id = convention;
    IF found IS NULL OR found > now() AT TIME ZONE 'UTC' THEN
      RAISE EXCEPTION 'That convention has no signup round that has already started';
    END IF;
    EXECUTE format('COMMENT ON SCHEMA public IS %L', prefix || found);
  END IF;

  INSERT INTO reset_cutoff VALUES (found);
END $$;

CREATE TEMP TABLE reset_profiles ON COMMIT DROP AS
  SELECT id FROM user_con_profiles WHERE convention_id = (SELECT id FROM reset_convention);
CREATE UNIQUE INDEX ON reset_profiles (id);

-- Priorities are positions among a person's pending choices, so a choice that was executed lost its place. Rebuild the
-- order by undoing the executions, latest first: each goes back in front of the choice that was next when it ran.
CREATE TEMP TABLE reset_order ON COMMIT DROP AS
  SELECT c.id, c.user_con_profile_id, c.priority::numeric AS position
  FROM signup_ranked_choices c JOIN reset_profiles p ON p.id = c.user_con_profile_id
  WHERE c.state = 'pending' AND c.created_at < (SELECT cutoff FROM reset_cutoff);
CREATE UNIQUE INDEX ON reset_order (id);
CREATE INDEX ON reset_order (user_con_profile_id, position);

DO $$
DECLARE
  executed record;
  next_position numeric;
  previous_position numeric;
BEGIN
  FOR executed IN
    SELECT c.id, c.user_con_profile_id, d.after_signup_ranked_choice_id AS after_id
    FROM signup_ranked_choices c
    JOIN reset_profiles p ON p.id = c.user_con_profile_id
    LEFT JOIN LATERAL (
      SELECT * FROM ranked_choice_decisions
      WHERE signup_ranked_choice_id = c.id AND decision IN ('signup', 'waitlist')
      ORDER BY created_at DESC, id DESC LIMIT 1
    ) d ON true
    WHERE c.state <> 'pending' AND c.created_at < (SELECT cutoff FROM reset_cutoff)
    ORDER BY d.created_at DESC NULLS LAST, d.id DESC
  LOOP
    SELECT position INTO next_position FROM reset_order WHERE id = executed.after_id;
    IF next_position IS NULL THEN
      SELECT coalesce(max(position), 0) + 1 INTO next_position
      FROM reset_order WHERE user_con_profile_id = executed.user_con_profile_id;
    ELSE
      SELECT coalesce(max(position), next_position - 1) INTO previous_position
      FROM reset_order WHERE user_con_profile_id = executed.user_con_profile_id AND position < next_position;
      next_position := (previous_position + next_position) / 2;
    END IF;
    INSERT INTO reset_order VALUES (executed.id, executed.user_con_profile_id, next_position);
  END LOOP;
END $$;

DELETE FROM ranked_choice_decisions
WHERE signup_round_id IN (SELECT id FROM signup_rounds WHERE convention_id = (SELECT id FROM reset_convention));

DELETE FROM signup_ranked_choices
WHERE user_con_profile_id IN (SELECT id FROM reset_profiles) AND created_at >= (SELECT cutoff FROM reset_cutoff);

-- Priorities are unique per person and state, so clear the way before numbering them again
UPDATE signup_ranked_choices SET priority = -id WHERE id IN (SELECT id FROM reset_order);

UPDATE signup_ranked_choices c SET
  state = 'pending',
  result_signup_id = NULL,
  result_signup_request_id = NULL,
  priority = o.priority
FROM (
  SELECT id, row_number() OVER (PARTITION BY user_con_profile_id ORDER BY position, id) AS priority FROM reset_order
) o
WHERE c.id = o.id;

CREATE TEMP TABLE reset_signups ON COMMIT DROP AS
  SELECT s.id
  FROM signups s
  JOIN reset_profiles p ON p.id = s.user_con_profile_id
  JOIN runs r ON r.id = s.run_id
  WHERE s.created_at >= (SELECT cutoff FROM reset_cutoff)
    AND NOT EXISTS (
      SELECT 1 FROM team_members t WHERE t.event_id = r.event_id AND t.user_con_profile_id = s.user_con_profile_id
    );
CREATE UNIQUE INDEX ON reset_signups (id);

CREATE TEMP TABLE reset_changes ON COMMIT DROP AS
  SELECT id FROM signup_changes WHERE signup_id IN (SELECT id FROM reset_signups);
CREATE UNIQUE INDEX ON reset_changes (id);

UPDATE signup_changes SET previous_signup_change_id = NULL
WHERE previous_signup_change_id IN (SELECT id FROM reset_changes);
DELETE FROM signup_changes WHERE id IN (SELECT id FROM reset_changes);
DELETE FROM signups WHERE id IN (SELECT id FROM reset_signups);

DELETE FROM ranked_choice_user_constraints
WHERE user_con_profile_id IN (SELECT id FROM reset_profiles) AND created_at >= (SELECT cutoff FROM reset_cutoff);

-- Move every round by the same amount, so that round 1 starts on the next five-minute mark after :hours from now
UPDATE signup_rounds SET
  start = start + (
    to_timestamp(ceil(extract(epoch FROM now() + make_interval(secs => (SELECT hours FROM reset_convention) * 3600)) / 300) * 300)
      AT TIME ZONE 'UTC'
    - (SELECT min(start) FROM signup_rounds WHERE convention_id = (SELECT id FROM reset_convention))
  ),
  executed_at = NULL
WHERE convention_id = (SELECT id FROM reset_convention) AND start IS NOT NULL;

SELECT
  (SELECT count(*) FROM signup_ranked_choices WHERE user_con_profile_id IN (SELECT id FROM reset_profiles)) AS pending_choices,
  (SELECT count(*) FROM signups s JOIN reset_profiles p ON p.id = s.user_con_profile_id) AS signups_kept,
  (SELECT count(*) FROM reset_signups) AS signups_removed;

SELECT start AS "round starts (UTC)", maximum_event_signups AS max_signups
FROM signup_rounds
WHERE convention_id = (SELECT id FROM reset_convention) AND start IS NOT NULL
ORDER BY start;

COMMIT;
