-- Replaces personal data and secrets in a copy of the production database. script/load_staging_database runs this
-- inside the transaction that loads the copy, so the unscrubbed data is never committed. Pass :password_hash, the
-- bcrypt hash that every account gets.
--
-- When a column holding personal data is added to the schema, add it here.

-- The dump that runs before this leaves search_path empty
SET search_path = public;

-- Every address goes to Amazon's mailbox simulator, which is the only place staging is allowed to send mail
UPDATE users SET
  first_name = 'Test',
  last_name = 'User ' || id,
  email = 'success+user' || id || '@simulator.amazonses.com',
  encrypted_password = :'password_hash',
  reset_password_token = NULL,
  reset_password_sent_at = NULL,
  current_sign_in_ip = NULL,
  last_sign_in_ip = NULL,
  legacy_password_md5 = NULL,
  legacy_password_sha1 = NULL,
  legacy_password_sha1_salt = NULL;

UPDATE user_con_profiles SET
  first_name = 'Test',
  last_name = 'User ' || user_id,
  nickname = NULL,
  -- Keeps the year, which age restrictions depend on
  birth_date = date_trunc('year', birth_date)::date,
  gender = NULL,
  address = NULL,
  city = NULL,
  state = NULL,
  zipcode = NULL,
  country = NULL,
  day_phone = NULL,
  evening_phone = NULL,
  mobile_phone = NULL,
  best_call_time = NULL,
  preferred_contact = NULL,
  bio = NULL,
  additional_info = '{}',
  allow_sms = false,
  gravatar_enabled = false,
  ical_secret = gen_random_uuid()::text;

UPDATE staff_positions SET
  email = CASE WHEN email <> '' THEN 'success+staff' || id || '@simulator.amazonses.com' ELSE email END,
  cc_addresses = '{}',
  email_aliases = '{}';

UPDATE events SET
  author = CASE WHEN author <> '' THEN 'Author ' || id ELSE author END,
  email = CASE WHEN email <> '' THEN 'success+event' || id || '@simulator.amazonses.com' ELSE email END,
  con_mail_destination = NULL,
  admin_notes = NULL,
  additional_info = '{}';

UPDATE event_proposals SET
  email = CASE WHEN email <> '' THEN 'success+proposal' || id || '@simulator.amazonses.com' ELSE email END,
  admin_notes = NULL,
  additional_info = '{}';

UPDATE orders SET charge_id = NULL, payment_note = NULL;

-- Each convention moves to a subdomain of staging.neilhosting.net: y.interconlarp.org becomes
-- y-interconlarp-org.staging.neilhosting.net, which the wildcard certificate covers
UPDATE conventions SET
  domain = replace(domain, '.', '-') || '.staging.neilhosting.net',
  email_from = regexp_replace(email_from, '@[^>]+', '@' || replace(domain, '.', '-') || '.staging.neilhosting.net'),
  event_mailing_list_domain = NULL,
  stripe_account_id = NULL,
  stripe_account_ready_to_charge = false;

-- Pages are public already; the other search documents hold names and email addresses
DELETE FROM pg_search_documents WHERE searchable_type IS DISTINCT FROM 'Page';

-- Uploaded files aren't copied, but their names can identify people
UPDATE active_storage_blobs SET filename = 'file-' || id || COALESCE(substring(filename from '\.[A-Za-z0-9]+$'), '');

-- The data of user_activity_alerts is left out of the copy
DELETE FROM notification_destinations WHERE source_type = 'UserActivityAlert';

-- Third-party applications have real secrets and callback URLs. The site's own frontend stays, with a new secret.
DELETE FROM oauth_applications WHERE NOT is_intercode_frontend;
UPDATE oauth_applications SET secret = replace(gen_random_uuid()::text || gen_random_uuid()::text, '-', '');
