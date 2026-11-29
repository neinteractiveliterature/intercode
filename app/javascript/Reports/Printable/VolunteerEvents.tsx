import { useContext } from 'react';
import { useTranslation } from 'react-i18next';
import { useLoaderData } from 'react-router';
import { DateTime } from 'luxon';

import { apolloClientContext } from 'AppContexts';
import AppRootContext from '../../AppRootContext';
import { formatRunDayAndTime } from './formatting';
import PrintableReportPage from './PrintableReportPage';
import { PrintableVolunteerEventsQueryDocument } from './queries.generated';
import type { Route } from './+types/VolunteerEvents';

export const clientLoader = async ({ context }: Route.ClientLoaderArgs) => {
  const client = context.get(apolloClientContext);
  const { data } = await client.query({
    query: PrintableVolunteerEventsQueryDocument,
    fetchPolicy: 'no-cache',
    errorPolicy: 'none',
  });
  return data;
};

function VolunteerEvents(): React.JSX.Element {
  const { t } = useTranslation();
  const { timezoneName } = useContext(AppRootContext);
  const { convention } = useLoaderData<typeof clientLoader>();

  return (
    <PrintableReportPage conventionName={convention.name} reportName={t('admin.reports.menu.volunteerEventSignups')}>
      {convention.reports.printable.volunteer_events.map((event) => (
        <div className="page-break-after" key={event.id}>
          <h1>{event.title}</h1>
          <ul className="list-unstyled" style={{ columns: '3 auto' }}>
            {event.runs.map((run) => (
              <li key={run.id}>
                {/* work around poor cross-browser column break avoidance */}
                <div className="mb-4" style={{ display: 'inline-block' }}>
                  <p className="fw-bold mb-0">
                    {formatRunDayAndTime(DateTime.fromISO(run.starts_at, { zone: timezoneName }), t)}
                  </p>
                  {run.has_signups ? (
                    <ul className="list-unstyled">
                      {run.signup_names.map((name, index) => (
                        <li key={index}>{name}</li>
                      ))}
                    </ul>
                  ) : (
                    <div className="text-danger">{t('admin.reports.printable.noSignups')}</div>
                  )}
                </div>
              </li>
            ))}
          </ul>
        </div>
      ))}
    </PrintableReportPage>
  );
}

export default VolunteerEvents;
