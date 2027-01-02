import { useMemo } from 'react';

import { redirect, useActionData, useLoaderData, useSubmit } from 'react-router';
import pick from 'lodash/pick';
import { ErrorDisplay } from '@neinteractiveliterature/litform';

import ConventionForm, { ConventionFormConvention } from './ConventionForm';
import ConventionFormHeader from './ConventionFormHeader';
import usePageTitle from '../usePageTitle';
import useAuthorizationRequired from '../Authentication/useAuthorizationRequired';
import { ConventionAdminConventionQueryDocument } from './queries.generated';
import { ConventionInput } from '../graphqlTypes.generated';
import { apolloClientContext } from 'AppContexts';
import { UpdateConventionDocument } from './mutations.generated';
import type { Route } from './+types/index';

export const clientAction = async ({ context, request }: Route.ClientActionArgs) => {
  const client = context.get(apolloClientContext);
  try {
    const formData = await request.formData();
    const favicon = formData.get('favicon') as File | null;
    const openGraphImage = formData.get('openGraphImage') as File | null;
    const convention = JSON.parse(formData.get('convention')?.toString() ?? '{}') as ConventionFormConvention;

    const conventionInput: ConventionInput = {
      ...pick(convention, [
        'accepting_proposals',
        'starts_at',
        'ends_at',
        'name',
        'domain',
        'email_from',
        'email_mode',
        'event_mailing_list_domain',
        'location',
        'timezone_name',
        'timezone_mode',
        'show_schedule',
        'show_event_list',
        'maximum_tickets',
        'signup_mode',
        'signup_automation_mode',
        'signup_requests_open',
        'site_mode',
        'hidden',
        'ticket_name',
        'ticket_mode',
        'clickwrap_agreement',
        'language',
        'queue_no_ticket_reminder_advance_seconds',
        'ranked_choice_max_total_signups',
      ]),
      defaultLayoutId: convention.defaultLayout?.id.toString(),
      rootPageId: convention.rootPage.id.toString(),
      catchAllStaffPositionId: convention.catch_all_staff_position?.id.toString(),
      defaultCurrencyCode: convention.default_currency_code,
      ...(favicon == null ? {} : { favicon }),
      ...(openGraphImage == null ? {} : { openGraphImage }),
    };

    await client.mutate({
      mutation: UpdateConventionDocument,
      variables: {
        input: {
          convention: conventionInput,
        },
      },
    });
  } catch (error) {
    return error;
  }

  await client.resetStore();
  return redirect('/');
};

export const clientLoader = async ({ context }: Route.ClientLoaderArgs) => {
  const client = context.get(apolloClientContext);
  const { data } = await client.query({
    query: ConventionAdminConventionQueryDocument,
    errorPolicy: 'none',
  });
  return data;
};

function ConventionAdmin() {
  const data = useLoaderData<typeof clientLoader>();
  const authorizationWarning = useAuthorizationRequired('can_update_convention');
  const submit = useSubmit();
  const mutationError = useActionData<typeof clientAction>();

  const initialConvention: ConventionFormConvention = useMemo(() => {
    return {
      ...data.convention,
    };
  }, [data]);

  usePageTitle('Convention Settings');

  if (authorizationWarning) return authorizationWarning;

  const saveConvention = async (
    convention: ConventionFormConvention,
    openGraphImage: File | null | undefined,
    favicon: File | null | undefined,
  ) => {
    const formData = new FormData();
    formData.set('convention', JSON.stringify(convention));
    if (openGraphImage) {
      formData.set('openGraphImage', openGraphImage);
    }
    if (favicon) {
      formData.set('favicon', favicon);
    }
    submit(formData, { method: 'PATCH', action: '.', encType: 'multipart/form-data' });
  };

  return (
    <div className="mb-4">
      <div className="mb-4">
        <ConventionFormHeader convention={data.convention} compact />
      </div>

      <ConventionForm
        initialConvention={initialConvention}
        saveConvention={saveConvention}
        cmsLayouts={data.convention.cmsLayouts}
        pages={data.convention.cmsPages}
        rootSite={data.rootSite}
      />

      <ErrorDisplay graphQLError={mutationError} />
    </div>
  );
}

export default ConventionAdmin;
