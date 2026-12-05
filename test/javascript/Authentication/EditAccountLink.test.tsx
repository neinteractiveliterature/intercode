import parsePageContent from '../../../app/javascript/parsePageContent';
import {
  AuthenticationManager,
  AuthenticationManagerContext,
} from '../../../app/javascript/Authentication/authenticationManager';
import { render } from '../testUtils';

async function renderLink(issuerUrl: string) {
  const authenticationManager = new AuthenticationManager();
  authenticationManager.issuerUrl = issuerUrl;
  const { bodyComponents } = parsePageContent('<a href="/users/edit" class="account">edit your site account</a>');

  return await render(
    <AuthenticationManagerContext.Provider value={authenticationManager}>
      {bodyComponents}
    </AuthenticationManagerContext.Provider>,
  );
}

describe('account links in CMS content', () => {
  it('point at the root site from a convention site', async () => {
    const { getByRole } = await renderLink('https://root.example.com/');

    const link = getByRole('link', { name: 'edit your site account' });
    expect(link.getAttribute('href')).toBe('https://root.example.com/users/edit');
    expect(link.className).toBe('account');
  });

  it('stay within the app on the root site', async () => {
    const { getByRole } = await renderLink(window.location.origin);

    const link = getByRole('link', { name: 'edit your site account' });
    expect(link.getAttribute('href')).toBe('/users/edit');
    expect(link.className).toBe('account');
  });
});
