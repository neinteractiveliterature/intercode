import { useTranslation } from 'react-i18next';
import { useLoaderData } from 'react-router';

import { apolloClientContext } from 'AppContexts';
import PrintableEventReport from './PrintableEventReport';
import PrintableReportPage from './PrintableReportPage';
import { PrintablePerEventQueryDocument } from './queries.generated';
import type { Route } from './+types/PerEvent';

export const clientLoader = async ({ context }: Route.ClientLoaderArgs) => {
  const client = context.get(apolloClientContext);
  const { data } = await client.query({
    query: PrintablePerEventQueryDocument,
    fetchPolicy: 'no-cache',
    errorPolicy: 'none',
  });
  return data;
};

function PerEvent(): React.JSX.Element {
  const { t } = useTranslation();
  const { convention } = useLoaderData<typeof clientLoader>();

  return (
    <PrintableReportPage conventionName={convention.name} reportName={t('admin.reports.menu.perEventReport')}>
      {convention.reports.printable.events.map((event) => (
        <PrintableEventReport event={event} key={event.id} />
      ))}
    </PrintableReportPage>
  );
}

export default PerEvent;
