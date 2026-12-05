import { useContext } from 'react';
import { Navigate } from 'react-router';

import AppRootContext from '../AppRootContext';
import DeviseSignInPage from './DeviseSignInPage';
import useLoginRequired from './useLoginRequired';

// Signing in to a convention's site goes by way of the root site, so there this starts that flow instead of showing a
// form. It comes back to the home page, since coming back here would only start it again if signing in hadn't worked.
function ConventionSignIn() {
  const loginRequired = useLoginRequired('/');

  return loginRequired === false ? <Navigate to="/" replace /> : loginRequired;
}

function SignInRoute(): React.JSX.Element {
  const { conventionName } = useContext(AppRootContext);

  return conventionName ? <ConventionSignIn /> : <DeviseSignInPage />;
}

export default SignInRoute;
