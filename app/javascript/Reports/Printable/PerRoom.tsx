import { useContext } from 'react';
import { useTranslation } from 'react-i18next';
import { useLoaderData } from 'react-router';
import { DateTime } from 'luxon';

import { apolloClientContext } from 'AppContexts';
import AppRootContext from '../../AppRootContext';
import { formatCompactRunTime, formatDayHeading, formatList, runsForEachConventionDay } from './formatting';
import PrintableReportPage from './PrintableReportPage';
import { PrintablePerRoomQueryData, PrintablePerRoomQueryDocument } from './queries.generated';
import type { Route } from './+types/PerRoom';

export const clientLoader = async ({ context }: Route.ClientLoaderArgs) => {
  const client = context.get(apolloClientContext);
  const { data } = await client.query({
    query: PrintablePerRoomQueryDocument,
    fetchPolicy: 'no-cache',
    errorPolicy: 'none',
  });
  return data;
};

type RoomSchedule = PrintablePerRoomQueryData['convention']['reports']['printable']['rooms'][number];

function RoomDay({ room, day, runs }: { room: RoomSchedule; day: DateTime; runs: RoomSchedule['runs'] }) {
  const { t, i18n } = useTranslation();
  const { timezoneName } = useContext(AppRootContext);
  const formatTime = (time: string) => formatCompactRunTime(DateTime.fromISO(time, { zone: timezoneName }), t);

  return (
    <section className="mb-4">
      <p className="fw-bold mb-0">{formatDayHeading(day, t)}</p>
      {runs.length > 0 && (
        <table className="table table-striped" style={{ width: 'auto' }}>
          <tbody>
            {runs.map((run) => {
              const otherRooms = run.rooms
                .filter((otherRoom) => otherRoom.id !== room.id)
                .map((otherRoom) => otherRoom.name ?? '')
                .sort();

              return (
                <tr key={run.id}>
                  <td>
                    {formatTime(run.starts_at)} &ndash; {formatTime(run.ends_at)}
                  </td>
                  <td>
                    {run.event_title}
                    {run.title_suffix && <> ({run.title_suffix})</>}
                    {otherRooms.length > 0 && (
                      <>
                        <br />
                        <small>
                          {t('admin.reports.printable.alsoIn', { rooms: formatList(otherRooms, i18n.language) })}
                        </small>
                      </>
                    )}
                  </td>
                </tr>
              );
            })}
          </tbody>
        </table>
      )}
    </section>
  );
}

function PerRoom(): React.JSX.Element {
  const { t } = useTranslation();
  const { timezoneName } = useContext(AppRootContext);
  const { convention } = useLoaderData<typeof clientLoader>();

  return (
    <PrintableReportPage conventionName={convention.name} reportName={t('admin.reports.menu.perRoomReport')}>
      {convention.reports.printable.rooms.map((room) => (
        <div className="page-break-after" key={room.id}>
          <h1>{room.name}</h1>
          {convention.starts_at &&
            convention.ends_at &&
            runsForEachConventionDay(room.runs, convention.starts_at, convention.ends_at, timezoneName).map(
              ({ day, runs }) => <RoomDay room={room} day={day} runs={runs} key={day.toMillis()} />,
            )}
        </div>
      ))}
    </PrintableReportPage>
  );
}

export default PerRoom;
