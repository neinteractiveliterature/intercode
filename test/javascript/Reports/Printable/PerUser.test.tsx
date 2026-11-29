import { describe, expect, it } from 'vitest';
import { MockLink } from '@apollo/client/testing';

import { renderRoute, routeFromModule } from '../../testUtils';
import * as perUser from '../../../../app/javascript/Reports/Printable/PerUser';
import {
  PrintablePerUserQueryData,
  PrintablePerUserQueryDocument,
} from '../../../../app/javascript/Reports/Printable/queries.generated';
import { SignupState } from '../../../../app/javascript/graphqlTypes.generated';

function buildPage(page: number, name: string): PrintablePerUserQueryData {
  return {
    __typename: 'Query',
    convention: {
      __typename: 'Convention',
      id: '1',
      name: 'TestCon',
      reports: {
        __typename: 'ConventionReports',
        printable: {
          __typename: 'PrintableReports',
          attendees_paginated: {
            __typename: 'PrintableAttendeesPagination',
            current_page: page,
            total_pages: 2,
            entries: [
              {
                __typename: 'PrintableAttendee',
                id: `${page}`,
                name_inverted: name,
                signups: [
                  {
                    __typename: 'PrintableAttendeeSignup',
                    id: `${page}`,
                    state: SignupState.Confirmed,
                    run: {
                      __typename: 'PrintableScheduleRun',
                      id: '1',
                      starts_at: '2026-03-06T21:00:00Z',
                      ends_at: '2026-03-06T23:00:00Z',
                      title_suffix: 'Late',
                      event_title: 'Dog Show',
                      rooms: [{ __typename: 'Room', id: '1', name: 'Ballroom' }],
                    },
                  },
                ],
              },
            ],
          },
        },
      },
    },
  };
}

const pageMock = (page: number, name: string, delay?: number): MockLink.MockedResponse => ({
  request: { query: PrintablePerUserQueryDocument, variables: { page } },
  result: { data: buildPage(page, name) },
  delay,
});

const renderReport = (apolloMocks: MockLink.MockedResponse[]) =>
  renderRoute([routeFromModule('/reports/per_user', perUser)], {
    apolloMocks,
    initialEntries: ['/reports/per_user'],
    appRootContextValue: { timezoneName: 'UTC' },
  });

describe('per user report', () => {
  it('shows nothing until every page has loaded, then everyone on them', async () => {
    const { findByRole, findByText, queryByText, getAllByText } = await renderReport([
      pageMock(1, 'Abbott, Alice'),
      pageMock(2, 'Zimmer, Zelda', 100),
    ]);

    expect(await findByText('Loading report: page 1 of 2…')).toBeInTheDocument();
    expect(queryByText('Abbott, Alice')).not.toBeInTheDocument();

    expect(await findByRole('heading', { name: 'Zimmer, Zelda' })).toBeInTheDocument();
    expect(await findByRole('heading', { name: 'Abbott, Alice' })).toBeInTheDocument();
    expect(getAllByText('Fri 9:00pm')).toHaveLength(2);
    expect(getAllByText('Ballroom')).toHaveLength(2);
  });

  it('shows an error instead of part of the report if a page fails to load', async () => {
    const { findByText, queryByText } = await renderReport([
      pageMock(1, 'Abbott, Alice'),
      {
        request: { query: PrintablePerUserQueryDocument, variables: { page: 2 } },
        error: new Error('Page two exploded'),
      },
    ]);

    expect(await findByText(/Page two exploded/)).toBeInTheDocument();
    expect(queryByText('Abbott, Alice')).not.toBeInTheDocument();
  });
});
