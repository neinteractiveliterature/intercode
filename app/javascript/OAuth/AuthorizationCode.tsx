import { CopyToClipboardButton } from '@neinteractiveliterature/litform';
import { useTranslation } from 'react-i18next';
import { useSearchParams } from 'react-router';

import usePageTitle from '../usePageTitle';

// Where Doorkeeper sends the authorization code of a client with the out-of-band redirect URI, which has no page of its
// own to be sent back to
function AuthorizationCode() {
  const { t } = useTranslation();
  const [searchParams] = useSearchParams();
  const code = searchParams.get('code');
  usePageTitle(t('oauth.authorizationCode.title'));

  return (
    <>
      <h1>{t('oauth.authorizationCode.title')}</h1>
      {code ? (
        <>
          <p>{t('oauth.authorizationCode.description')}</p>
          <div className="d-flex align-items-center gap-2">
            <code className="bg-light px-2 py-1 rounded text-break">{code}</code>
            <CopyToClipboardButton
              className="btn btn-sm btn-outline-secondary"
              text={code}
              copiedProps={{ className: 'btn btn-sm btn-outline-success' }}
              defaultText={t('copyToClipboard.defaultText')}
              copiedText={t('copyToClipboard.defaultSuccess')}
              iconSet="bootstrap-icons"
            />
          </div>
        </>
      ) : (
        <p>{t('oauth.authorizationCode.missing')}</p>
      )}
    </>
  );
}

export default AuthorizationCode;
