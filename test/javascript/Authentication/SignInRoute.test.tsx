import { vi } from 'vitest';
import { render } from '../testUtils';
import SignInRoute from '../../../app/javascript/Authentication/SignInRoute';
import {
  AuthenticationManager,
  AuthenticationManagerContext,
} from '../../../app/javascript/Authentication/authenticationManager';
import { AppRootContextValue } from '../../../app/javascript/AppRootContext';

vi.mock('../../../app/javascript/Authentication/DeviseSignInPage', () => ({
  default: () => <div>sign-in form</div>,
}));

function renderRoute(manager: AuthenticationManager, appRootContextValue: Partial<AppRootContextValue>) {
  return render(
    <AuthenticationManagerContext.Provider value={manager}>
      <SignInRoute />
    </AuthenticationManagerContext.Provider>,
    { appRootContextValue },
  );
}

describe('SignInRoute', () => {
  it('shows the sign-in form on the root site', async () => {
    const manager = new AuthenticationManager('test-client');
    const initiate = vi.spyOn(manager, 'initiateAuthentication');

    const { findByText } = await renderRoute(manager, { conventionName: undefined });

    await findByText('sign-in form');
    expect(initiate).not.toHaveBeenCalled();
  });

  it('starts the sign-in flow on a convention site, to end up on its home page', async () => {
    const manager = new AuthenticationManager('test-client');
    // never resolves: stays in the "redirecting" state
    const initiate = vi.spyOn(manager, 'initiateAuthentication').mockReturnValue(new Promise(() => {}));

    const { queryByText } = await renderRoute(manager, { conventionName: 'TestCon' });

    expect(initiate).toHaveBeenCalledWith('/');
    expect(queryByText('sign-in form')).toBeNull();
  });
});
