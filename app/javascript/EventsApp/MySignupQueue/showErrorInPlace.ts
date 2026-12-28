import { CombinedGraphQLErrors } from '@apollo/client';

import errorReporting from '../../ErrorReporting';

// useMutation's functions reject when the mutation fails, but these are called from event handlers that nothing
// awaits.  For a caller that shows the failure itself (from the mutation's error state), this keeps it from going
// unhandled.  GraphQL errors have been dealt with by the server; anything else (like a network failure) is still
// reported.
export default async function showErrorInPlace(action: () => Promise<unknown>, context: string) {
  try {
    await action();
  } catch (error) {
    if (!CombinedGraphQLErrors.is(error)) {
      errorReporting().error(error instanceof Error ? error : String(error), { tags: { context } });
    }
  }
}
