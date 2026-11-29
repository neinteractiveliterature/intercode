import { useContext } from 'react';
import { useTranslation } from 'react-i18next';
import { useLoaderData } from 'react-router';
import { DateTime } from 'luxon';

import { apolloClientContext } from 'AppContexts';
import AppRootContext from '../../AppRootContext';
import { formatDayHeading, formatList, formatRunTime, groupRunsByConventionDay } from './formatting';
import PrintableReportPage from './PrintableReportPage';
import { PrintableEventsByTimeQueryDocument, PrintableScheduleRunFieldsFragment } from './queries.generated';
import type { Route } from './+types/EventsByTime';

export const clientLoader = async ({ context }: Route.ClientLoaderArgs) => {
  const client = context.get(apolloClientContext);
  const { data } = await client.query({
    query: PrintableEventsByTimeQueryDocument,
    fetchPolicy: 'no-cache',
    errorPolicy: 'none',
  });
  return data;
};

function DaySchedule({ day, runs }: { day: DateTime; runs: PrintableScheduleRunFieldsFragment[] }) {
  const { t, i18n } = useTranslation();
  const { timezoneName } = useContext(AppRootContext);

  return (
    <div className="page-break-after">
      <h1>{formatDayHeading(day, t)}</h1>
      <table>
        <tbody>
          {runs.map((run, index) => {
            // Only the first of the runs starting at the same time is marked with it
            const newTime = index === 0 || runs[index - 1].starts_at !== run.starts_at;
            const roomNames = run.rooms.map((room) => room.name ?? '');

            return (
              <tr key={run.id} style={newTime ? { borderTop: '1px #666 solid' } : undefined}>
                <th scope="row">
                  <div className="me-2">
                    {newTime && (
                      <strong>{formatRunTime(DateTime.fromISO(run.starts_at, { zone: timezoneName }), t)}</strong>
                    )}
                  </div>
                </th>
                <td>
                  {run.event_title}
                  {run.title_suffix && <> ({run.title_suffix})</>}
                  {roomNames.length > 0 && <> &mdash; {formatList(roomNames, i18n.language)}</>}
                </td>
              </tr>
            );
          })}
        </tbody>
      </table>
    </div>
  );
}

function EventsByTime(): React.JSX.Element {
  const { t } = useTranslation();
  const { timezoneName } = useContext(AppRootContext);
  const data = useLoaderData<typeof clientLoader>();
  const days = groupRunsByConventionDay(data.convention.reports.printable.events_by_time, timezoneName);

  return (
    <PrintableReportPage conventionName={data.convention.name} reportName={t('admin.reports.menu.eventsByTime')}>
      {days.length > 0 ? (
        days.map(({ day, runs }) => <DaySchedule day={day} runs={runs} key={day.toMillis()} />)
      ) : (
        <p>{t('admin.reports.printable.noEventsScheduled')}</p>
      )}
    </PrintableReportPage>
  );
}

export default EventsByTime;
