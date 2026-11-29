import { useTranslation } from 'react-i18next';
import { useLoaderData } from 'react-router';

import { apolloClientContext } from 'AppContexts';
import PrintableAttendeeReport from './PrintableAttendeeReport';
import PrintableEventReport from './PrintableEventReport';
import PrintableReportPage from './PrintableReportPage';
import { PrintableSingleUserQueryDocument } from './queries.generated';
import type { Route } from './+types/SingleUser';

export const clientLoader = async ({ context, params }: Route.ClientLoaderArgs) => {
  const client = context.get(apolloClientContext);
  const { data } = await client.query({
    query: PrintableSingleUserQueryDocument,
    variables: { userConProfileId: params.userConProfileId },
    fetchPolicy: 'no-cache',
    errorPolicy: 'none',
  });
  return data;
};

function SingleUser(): React.JSX.Element {
  const { t } = useTranslation();
  const { convention } = useLoaderData<typeof clientLoader>();
  const { attendee } = convention.reports.printable;

  return (
    <PrintableReportPage conventionName={convention.name} reportName={t('admin.reports.printable.singleUserReport')}>
      <PrintableAttendeeReport attendee={attendee} />
      {attendee.team_member_events.map((event) => (
        <PrintableEventReport event={event} key={event.id} />
      ))}
    </PrintableReportPage>
  );
}

export default SingleUser;
