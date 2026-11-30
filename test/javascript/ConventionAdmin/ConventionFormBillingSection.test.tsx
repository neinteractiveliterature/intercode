import { render } from '../testUtils';
import ConventionFormBillingSection from '../../../app/javascript/ConventionAdmin/ConventionFormBillingSection';
import { ConventionFormConvention } from '../../../app/javascript/ConventionAdmin/ConventionForm';
import { TicketMode } from '../../../app/javascript/graphqlTypes.generated';

describe('ConventionFormBillingSection', () => {
  function renderWithStripeAccount(state: { charges_enabled: boolean; details_submitted: boolean }) {
    const convention = {
      __typename: 'Convention',
      name: 'TestCon',
      ticket_name: 'ticket',
      ticketNamePlural: 'tickets',
      ticket_mode: TicketMode.RequiredForSignup,
      default_currency_code: 'USD',
      maximum_tickets: null,
      stripe_account: {
        __typename: 'StripeAccount',
        id: 'acct_123',
        email: 'treasurer@convention.test',
        display_name: 'TestCon',
        ...state,
      },
    } as ConventionFormConvention;

    return render(<ConventionFormBillingSection convention={convention} setConvention={() => {}} disabled={false} />);
  }

  it('offers to continue setup when details have not been submitted', async () => {
    const { findByText, getByRole } = await renderWithStripeAccount({
      charges_enabled: false,
      details_submitted: false,
    });

    expect(await findByText(/still in the setup process/)).toBeInTheDocument();
    expect(getByRole('button', { name: 'Continue Stripe account setup for TestCon' })).toBeInTheDocument();
  });

  it('says Stripe has the details when charges are not enabled yet', async () => {
    const { findByText, getByRole, queryByText } = await renderWithStripeAccount({
      charges_enabled: false,
      details_submitted: true,
    });

    expect(await findByText(/has submitted its details to Stripe/)).toBeInTheDocument();
    expect(getByRole('button', { name: 'See if Stripe needs more information' })).toBeInTheDocument();
    expect(queryByText(/still in the setup process/)).not.toBeInTheDocument();
  });

  it('offers nothing further once charges are enabled', async () => {
    const { findByText, queryByRole } = await renderWithStripeAccount({
      charges_enabled: true,
      details_submitted: true,
    });

    expect(await findByText(/is able to sell tickets/)).toBeInTheDocument();
    expect(queryByRole('button', { name: /Stripe/ })).not.toBeInTheDocument();
  });
});
