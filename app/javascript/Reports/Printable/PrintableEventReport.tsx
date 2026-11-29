import { useContext } from 'react';
import { useTranslation } from 'react-i18next';
import { DateTime } from 'luxon';

import AppRootContext from '../../AppRootContext';
import { formatRunDayAndTime } from './formatting';
import { PrintableEventFieldsFragment } from './queries.generated';

type PrintableBucket = PrintableEventFieldsFragment['buckets'][number];
type PrintableRun = PrintableEventFieldsFragment['runs'][number];

function BucketCapacity({ bucket }: { bucket: PrintableBucket }) {
  const { t } = useTranslation();

  if (!bucket.slots_limited) {
    return <>{t('admin.reports.printable.unlimited')}</>;
  }

  if (bucket.minimum_slots === bucket.total_slots) {
    return <>{bucket.total_slots}</>;
  }

  return (
    <>
      {bucket.minimum_slots}-{bucket.total_slots}
    </>
  );
}

function PrintableEventRunReport({ event, run }: { event: PrintableEventFieldsFragment; run: PrintableRun }) {
  const { t } = useTranslation();
  const { timezoneName } = useContext(AppRootContext);

  return (
    <div className="page-break-after">
      <section>
        <div className="d-flex">
          <div className="col ps-0">
            <h1>
              {event.title}
              {run.title_suffix && (
                <>
                  <br />
                  {run.title_suffix}
                </>
              )}
            </h1>
            <ul className="list-inline">
              {event.buckets.map((bucket) => (
                <li className="list-inline-item me-4" key={bucket.id}>
                  <strong>{bucket.name}:</strong> <BucketCapacity bucket={bucket} />
                </li>
              ))}
            </ul>
          </div>
          <div className="text-end fw-bold mt-2">
            {formatRunDayAndTime(DateTime.fromISO(run.starts_at, { zone: timezoneName }), t)}
            <br />
            {run.room_names.join(', ')}
          </div>
        </div>
      </section>
      <section>
        <div className="d-flex">
          <div className="me-1">
            <strong>{event.team_member_heading}:</strong>
          </div>
          <div>
            <ul className="list-unstyled">
              {event.team_member_names.map((name, index) => (
                <li key={index}>{name}</li>
              ))}
            </ul>
          </div>
        </div>
      </section>
      <section>
        <p className="fw-bold mb-0">
          {t('admin.reports.printable.confirmedSignups', { count: run.confirmed_count })}
          {run.confirmed_buckets_description && <> &mdash; {run.confirmed_buckets_description}</>}
        </p>
        <ul className="list-unstyled" style={{ columns: '2 auto' }}>
          {run.confirmed_signups.map((signup) => (
            <li key={signup.id}>
              {signup.name_inverted}
              {!signup.counted && <> {t('admin.reports.printable.notCounted')}</>}
            </li>
          ))}
        </ul>
      </section>
      {run.waitlist_count > 0 && (
        <section>
          <p className="fw-bold mb-0">
            {t('admin.reports.printable.waitlistedSignups', { count: run.waitlist_count })}
          </p>
          <ol>
            {run.waitlisted_signups.map((signup) => (
              <li key={signup.id}>
                {signup.name_inverted}
                {event.buckets.length > 0 && <> ({signup.requested_bucket_name})</>}
              </li>
            ))}
          </ol>
        </section>
      )}
      {run.available_slot_count > 0 && (
        <section>
          <p className="fw-bold">{t('admin.reports.printable.availableSlots', { count: run.available_slot_count })}</p>
        </section>
      )}
    </div>
  );
}

function PrintableEventReport({ event }: { event: PrintableEventFieldsFragment }): React.JSX.Element {
  return (
    <>
      {event.runs.map((run) => (
        <PrintableEventRunReport event={event} run={run} key={run.id} />
      ))}
    </>
  );
}

export default PrintableEventReport;
