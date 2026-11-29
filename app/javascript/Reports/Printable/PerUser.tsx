import { useEffect, useState } from 'react';
import { useTranslation } from 'react-i18next';
import { useLoaderData } from 'react-router';
import { useApolloClient } from '@apollo/client/react';
import { ApolloClient } from '@apollo/client';
import { ErrorDisplay, PageLoadingIndicator } from '@neinteractiveliterature/litform';

import { apolloClientContext } from 'AppContexts';
import PrintableAttendeeReport from './PrintableAttendeeReport';
import PrintableReportPage from './PrintableReportPage';
import { PrintableAttendeeFieldsFragment, PrintablePerUserQueryDocument } from './queries.generated';
import type { Route } from './+types/PerUser';

async function fetchPage(client: ApolloClient, page: number) {
  const { data } = await client.query({
    query: PrintablePerUserQueryDocument,
    variables: { page },
    fetchPolicy: 'no-cache',
    errorPolicy: 'none',
  });

  if (!data) {
    throw new Error(`No data returned for page ${page}`);
  }

  return data;
}

export const clientLoader = async ({ context }: Route.ClientLoaderArgs) => {
  return await fetchPage(context.get(apolloClientContext), 1);
};

// Every ticketed attendee is on this report, which is too much to load at once, so the rest of the pages are fetched one
// at a time after the first
function useRemainingPages(totalPages: number) {
  const client = useApolloClient();
  const [pages, setPages] = useState<PrintableAttendeeFieldsFragment[][]>([]);
  const [error, setError] = useState<Error>();

  useEffect(() => {
    let canceled = false;

    const loadPages = async () => {
      const loaded: PrintableAttendeeFieldsFragment[][] = [];
      for (let page = 2; page <= totalPages && !canceled; page += 1) {
        const data = await fetchPage(client, page);
        loaded.push(data.convention.reports.printable.attendees_paginated.entries);
        if (!canceled) {
          setPages([...loaded]);
        }
      }
    };

    loadPages().catch((e) => {
      if (!canceled) {
        setError(e);
      }
    });

    return () => {
      canceled = true;
    };
  }, [client, totalPages]);

  return { pages, error };
}

function PerUser(): React.JSX.Element {
  const { t } = useTranslation();
  const { convention } = useLoaderData<typeof clientLoader>();
  const { entries, total_pages: totalPages } = convention.reports.printable.attendees_paginated;
  const { pages, error } = useRemainingPages(totalPages);
  const loadedPageCount = pages.length + 1;
  const complete = loadedPageCount >= totalPages;

  return (
    <PrintableReportPage conventionName={convention.name} reportName={t('admin.reports.menu.perUserReport')}>
      {error ? (
        <ErrorDisplay stringError={error.message} />
      ) : complete ? (
        [entries, ...pages].flat().map((attendee) => <PrintableAttendeeReport attendee={attendee} key={attendee.id} />)
      ) : (
        // Nothing is shown until everything has loaded, so that a partial report can't be printed
        <div className="no-print text-center">
          <p>{t('admin.reports.printable.loadingPages', { loaded: loadedPageCount, total: totalPages })}</p>
          <PageLoadingIndicator visible />
        </div>
      )}
    </PrintableReportPage>
  );
}

export default PerUser;
