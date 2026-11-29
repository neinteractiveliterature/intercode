import React, { Component } from 'react';
import GraphQLQueryEditor from './CmsAdmin/CmsGraphqlQueriesAdmin/GraphQLQueryEditor';

// The /graphiql page, which only the development build routes (see routes.ts)
type ErrorBoundaryState = { error: Error | null };

class ErrorBoundary extends Component<{ children: React.ReactNode }, ErrorBoundaryState> {
  state: ErrorBoundaryState = { error: null };

  static getDerivedStateFromError(error: Error) {
    return { error };
  }

  render() {
    if (this.state.error) {
      return (
        <div style={{ padding: '1rem', fontFamily: 'monospace', whiteSpace: 'pre-wrap', color: 'red' }}>
          <strong>Error rendering GraphQL editor:</strong>
          {'\n'}
          {this.state.error.stack ?? this.state.error.message}
        </div>
      );
    }
    return this.props.children;
  }
}

function DevModeGraphiql(): React.JSX.Element {
  return (
    <ErrorBoundary>
      <div style={{ height: '100vh', padding: '1rem', boxSizing: 'border-box' }}>
        <GraphQLQueryEditor />
      </div>
    </ErrorBoundary>
  );
}

export default DevModeGraphiql;
