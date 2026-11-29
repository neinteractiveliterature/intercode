import { describe, expect, it } from 'vitest';
import { ApolloClient, InMemoryCache } from '@apollo/client';
import { MockLink } from '@apollo/client/testing';
import { RouterContextProvider } from 'react-router';

import { clientLoader } from '../../app/javascript/AppRoot';
import { apolloClientContext, appRootDataContext } from '../../app/javascript/AppContexts';
import { AppRootQueryData } from '../../app/javascript/appRootQueries.generated';
import { AppRootConvention, buildAppRootConvention, buildAppRootData } from './fixtures/appRoot';

type Profile = NonNullable<AppRootConvention['my_profile']>;

// Rails leaves these redirects to the app, so this is the only thing that makes them happen
describe('AppRoot clientLoader redirects', () => {
  const buildProfile = (overrides: Partial<Profile>): Profile => ({
    __typename: 'UserConProfile',
    id: '1',
    name: 'Test Person',
    email: 'test@example.com',
    mobile_phone: null,
    accepted_clickwrap_agreement: true,
    needs_update: false,
    name_without_nickname: 'Test Person',
    first_name: 'Test',
    last_name: 'Person',
    gravatar_enabled: false,
    gravatar_url: '',
    ticket: null,
    current_pending_order: null,
    ...overrides,
  });

  const load = async (path: string, profile: Partial<Profile>) => {
    const data: AppRootQueryData = {
      ...buildAppRootData(
        buildAppRootConvention({ clickwrap_agreement: 'Be nice', my_profile: buildProfile(profile) }),
      ),
      currentUser: { __typename: 'User', id: '1', name: 'Test Person' },
    };
    const context = new RouterContextProvider();
    context.set(apolloClientContext, new ApolloClient({ cache: new InMemoryCache(), link: new MockLink([]) }));
    context.set(appRootDataContext, Promise.resolve(data));
    const url = new URL(`https://test.example.com${path}`);

    const result = await clientLoader({ context, request: new Request(url), params: {}, pattern: path, url });
    return result instanceof Response ? result.headers.get('Location') : null;
  };

  it('sends someone who has not accepted the clickwrap agreement to it', async () => {
    expect(await load('/events', { accepted_clickwrap_agreement: false })).toEqual('/clickwrap_agreement');
  });

  it('sends someone whose profile needs updating to set it up', async () => {
    expect(await load('/events', { needs_update: true })).toEqual('/my_profile/setup');
  });

  it('lets someone with nothing outstanding through', async () => {
    expect(await load('/events', {})).toBeNull();
  });
});
