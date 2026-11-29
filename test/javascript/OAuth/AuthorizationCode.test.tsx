import { describe, expect, it } from 'vitest';

import AuthorizationCode from '../../../app/javascript/OAuth/AuthorizationCode';
import { renderRoute } from '../testUtils';

const renderPage = (search: string) =>
  renderRoute([{ path: '/oauth/authorize/native', Component: AuthorizationCode }], {
    initialEntries: [`/oauth/authorize/native${search}`],
  });

describe('AuthorizationCode', () => {
  it('shows the code from the address, to be copied', async () => {
    const { findByText, getByRole } = await renderPage('?code=abc123');

    expect(await findByText('abc123')).toBeInTheDocument();
    expect(getByRole('button', { name: /copy/i })).toBeInTheDocument();
  });

  it('says so when there is no code', async () => {
    const { findByText } = await renderPage('');

    expect(await findByText(/no authorization code/)).toBeInTheDocument();
  });
});
