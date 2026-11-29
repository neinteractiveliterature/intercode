import { useContext } from 'react';
import { useTranslation } from 'react-i18next';
import { DateTime } from 'luxon';

import AppRootContext from '../../AppRootContext';
import { formatRunDayAndTime } from './formatting';
import { PrintableAttendeeFieldsFragment } from './queries.generated';

function PrintableAttendeeReport({ attendee }: { attendee: PrintableAttendeeFieldsFragment }): React.JSX.Element {
  const { t } = useTranslation();
  const { timezoneName } = useContext(AppRootContext);

  return (
    <div className="page-break-after">
      <h1>{attendee.name_inverted}</h1>
      {attendee.signups.length > 0 && (
        <section>
          <p className="fw-bold mb-0">{t('admin.reports.printable.signedUpFor')}</p>
          <table className="table table-striped" style={{ width: 'auto' }}>
            <tbody>
              {attendee.signups.map((signup) => (
                <tr key={signup.id}>
                  <td>{formatRunDayAndTime(DateTime.fromISO(signup.run.starts_at, { zone: timezoneName }), t)}</td>
                  <td>{[...new Set(signup.run.rooms.map((room) => room.name ?? ''))].sort().join(', ')}</td>
                  <td>
                    {signup.run.event_title}
                    {signup.run.title_suffix && <> ({signup.run.title_suffix})</>}
                  </td>
                  <td>{t(`admin.reports.printable.signupStates.${signup.state}`)}</td>
                </tr>
              ))}
            </tbody>
          </table>
        </section>
      )}
    </div>
  );
}

export default PrintableAttendeeReport;
