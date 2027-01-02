import { DateTime } from 'luxon';
import { waitFor, render, userEvent } from '../testUtils';
import ConventionForm, {
  ConventionFormConvention,
  ConventionFormProps,
} from '../../../app/javascript/ConventionAdmin/ConventionForm';
import {
  EmailMode,
  ShowSchedule,
  SignupAutomationMode,
  SignupMode,
  SiteMode,
  TicketMode,
  TimezoneMode,
} from '../../../app/javascript/graphqlTypes.generated';
import { vi } from 'vitest';
import {
  CmsFilesAdminQueryData,
  CmsFilesAdminQueryDocument,
  CmsFilesAdminQueryVariables,
} from 'CmsAdmin/CmsFilesAdmin/queries.generated';
import { MockLink } from '@apollo/client/testing';

const mockCmsFilesAdminQuery: MockLink.MockedResponse<CmsFilesAdminQueryData, CmsFilesAdminQueryVariables> = {
  request: { query: CmsFilesAdminQueryDocument },
  result: {
    data: {
      __typename: 'Query',
      cmsParent: { __typename: 'Convention', id: '0', cmsFiles: [] },
      currentAbility: {
        __typename: 'Ability',
        can_create_cms_files: true,
      },
      convention: {
        __typename: 'Convention',
        id: '0',
        name: 'TestCon',
      },
    },
  },
};

describe('ConventionForm', () => {
  let user: ReturnType<typeof userEvent.setup>;

  beforeEach(() => {
    user = userEvent.setup();
  });

  const defaultInitialConvention: ConventionFormConvention = {
    __typename: 'Convention',
    canceled: false,
    clickwrap_agreement: null,
    cmsLayouts: [],
    defaultLayout: {
      __typename: 'CmsLayout',
      id: '0',
      name: 'Default layout',
    },
    default_currency_code: 'USD',
    email_from: 'noreply@convention.test',
    event_mailing_list_domain: null,
    id: '0',
    language: 'en',
    location: null,
    cmsPages: [],
    open_graph_image: null,
    catch_all_staff_position: null,
    favicon: null,
    queue_no_ticket_reminder_advance_seconds: null,
    ranked_choice_max_total_signups: null,
    stripe_account: null,
    signup_requests_open: false,
    stripe_account_ready_to_charge: true,
    ticket_mode: TicketMode.RequiredForSignup,
    starts_at: '',
    ends_at: '',
    name: '',
    domain: 'convention.test',
    timezone_name: 'America/New_York',
    timezone_mode: TimezoneMode.ConventionLocal,
    site_mode: SiteMode.Convention,
    signup_mode: SignupMode.SelfService,
    signup_automation_mode: SignupAutomationMode.None,
    accepting_proposals: false,
    show_schedule: ShowSchedule.No,
    show_event_list: ShowSchedule.No,
    hidden: false,
    signup_rounds: [
      {
        __typename: 'SignupRound',
        id: '0',
        start: null,
        maximum_event_signups: 'unlimited',
        ranked_choice_order: null,
      },
    ],
    maximum_tickets: null,
    ticket_name: 'ticket',
    ticketNamePlural: 'tickets',
    staff_positions: [],
    email_mode: EmailMode.Forward,
    rootPage: {
      __typename: 'Page',
      id: '0',
      name: 'Default layout',
    },
  };

  const renderConventionForm = (
    props?: Partial<ConventionFormProps>,
    initialConventionProps?: Partial<ConventionFormConvention>,
  ) =>
    render(
      <ConventionForm
        initialConvention={{ ...defaultInitialConvention, ...initialConventionProps }}
        rootSite={{ __typename: 'RootSite', url: 'https://example.com', id: '123' }}
        saveConvention={async () => {}}
        cmsLayouts={[]}
        pages={[]}
        {...props}
      />,
      {
        apolloMocks: [mockCmsFilesAdminQuery],
      },
    );

  test('it renders the given values', async () => {
    const now = DateTime.fromISO('2019-04-18T18:34:04.283Z', { zone: 'Etc/UTC' }).toISO();
    const { getByLabelText, getByText, getMultipleChoiceInput } = await renderConventionForm(
      {},
      {
        ...defaultInitialConvention,
        starts_at: now,
        ends_at: now,
        name: 'myName',
        domain: 'myDomain',
        timezone_name: 'Etc/UTC',
        accepting_proposals: true,
        show_schedule: ShowSchedule.Gms,
        signup_rounds: [
          {
            __typename: 'SignupRound',
            id: '1',
            start: null,
            maximum_event_signups: 'not_yet',
            ranked_choice_order: null,
          },
          {
            __typename: 'SignupRound',
            id: '2',
            start: now,
            maximum_event_signups: 'unlimited',
            ranked_choice_order: null,
          },
        ],
        maximum_tickets: 100,
      },
    );

    expect((getByLabelText('Convention starts') as HTMLInputElement).value).toEqual('2019-04-18');
    expect((getByLabelText('Convention ends') as HTMLInputElement).value).toEqual('2019-04-18');
    expect((getByLabelText('Name') as HTMLInputElement).value).toEqual('myName');
    expect((getByLabelText('Convention domain name') as HTMLInputElement).value).toEqual('myDomain');
    expect(getByText('Time zone').closest('div')).toHaveTextContent(
      'Time zoneUTC+00:00 Etc/UTC (Coordinated Universal Time)',
    );

    await user.click(getByText('Events'));

    expect(getMultipleChoiceInput('Accepting event proposals', 'Yes')?.checked).toBe(true);
    expect(
      getMultipleChoiceInput(
        'Show event schedule',
        'Only to event team members and users with any schedule viewing permissions',
      )?.checked,
    ).toBe(true);

    await user.click(getByText('Payments'));
    expect((getByLabelText('Maximum tickets') as HTMLInputElement).value).toEqual('100');
  });

  test('mutating form fields', async () => {
    const { getByText, getMultipleChoiceInput } = await renderConventionForm();

    await user.click(getByText('Events'));
    expect(getMultipleChoiceInput('Accepting event proposals', 'Yes')?.checked).toBe(false);
    await user.click(getMultipleChoiceInput('Accepting event proposals', 'Yes'));
    expect(getMultipleChoiceInput('Accepting event proposals', 'Yes')?.checked).toBe(true);
  });

  test('sets or clears the highest total signups limit in ranked choice conventions', async () => {
    const saveConvention = vi.fn();
    const { getByText, getByLabelText } = await renderConventionForm(
      { saveConvention },
      { signup_automation_mode: SignupAutomationMode.RankedChoice },
    );
    await user.click(getByText('Events'));
    const input = getByLabelText('Highest total event signups limit');
    const save = () => user.click(getByText('Save settings', { selector: 'button' }));

    await user.type(input, '15');
    await save();
    await waitFor(() => expect(saveConvention).toHaveBeenCalledTimes(1));
    expect(saveConvention.mock.calls[0][0].ranked_choice_max_total_signups).toBe(15);

    await user.clear(input);
    await save();
    await waitFor(() => expect(saveConvention).toHaveBeenCalledTimes(2));
    expect(saveConvention.mock.calls[1][0].ranked_choice_max_total_signups).toBeNull();
  });

  test('disables the total signups limit without ranked choice', async () => {
    const { getByText, getByLabelText } = await renderConventionForm();
    await user.click(getByText('Events'));

    expect(getByLabelText('Highest total event signups limit')).toBeDisabled();
  });

  test('onClickSave', async () => {
    const saveConvention = vi.fn();
    const { getByText } = await renderConventionForm({ saveConvention });

    await user.click(getByText('Save settings', { selector: 'button' }));
    await waitFor(() => expect(saveConvention).toHaveBeenCalledTimes(1));
    expect(saveConvention).toHaveBeenCalledWith(defaultInitialConvention, undefined, undefined);
  });
});
