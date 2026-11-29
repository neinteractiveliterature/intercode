import { ReactNode } from 'react';
import { useTranslation } from 'react-i18next';

import usePageTitle from '../../usePageTitle';

export type PrintableReportPageProps = {
  conventionName: string;
  reportName: string;
  children: ReactNode;
};

function PrintableReportPage({ conventionName, reportName, children }: PrintableReportPageProps): React.JSX.Element {
  const { t } = useTranslation();
  usePageTitle(reportName);

  return (
    <>
      <div className="no-print">
        <div className="alert alert-success">
          <h1>{t('admin.reports.printable.heading', { conventionName, reportName })}</h1>
          <p>{t('admin.reports.printable.paginationNotice')}</p>
        </div>
      </div>
      {children}
    </>
  );
}

export default PrintableReportPage;
