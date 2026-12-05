import { AnchorHTMLAttributes, useContext } from 'react';
import { Link } from 'react-router';
import { AuthenticationManagerContext } from './authenticationManager';

export const EDIT_ACCOUNT_PATH = '/users/edit';

// A link in CMS content to the account page, which only the root site has. From a convention's site it has to be a plain
// link to the root site, since the router would look for the page on this one.
export default function EditAccountLink({
  children,
  ...props
}: Omit<AnchorHTMLAttributes<HTMLAnchorElement>, 'href'>): React.JSX.Element {
  const { issuerUrl } = useContext(AuthenticationManagerContext);
  const url = new URL(EDIT_ACCOUNT_PATH, issuerUrl ?? window.location.origin);

  if (url.origin === window.location.origin) {
    return (
      <Link to={EDIT_ACCOUNT_PATH} {...props}>
        {children}
      </Link>
    );
  }

  return (
    <a href={url.toString()} {...props}>
      {children}
    </a>
  );
}
