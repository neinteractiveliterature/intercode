// The traffic around a ranked choice signup round, for k6. script/load_test/run supplies the settings, and
// VERBOSE=1 prints each error the server answers with.
//
// The counts below come from Sentry, for Intercon Y's first round (opening 2026-11-06 00:00 UTC), from 30 minutes
// before to an hour after. Sentry samples, so they are estimates. Each virtual user is one signed-in attendee, and each
// iteration is one thing an attendee did, picked in proportion to how often it happened in that phase.
import http from 'k6/http';
import exec from 'k6/execution';
import crypto from 'k6/crypto';
import { check, fail } from 'k6';
import { Counter, Trend } from 'k6/metrics';

const BASE_URL = __ENV.BASE_URL;
const PASSWORD = __ENV.PASSWORD;
const USER_IDS = JSON.parse(__ENV.USER_IDS);
const RATE = Number(__ENV.RATE || 1);
const MINUTES = Number(__ENV.MINUTES || 1); // multiplies the length of every phase

const OPERATIONS = JSON.parse(open('../../app/graphql/graphql_operations_generated.json'));

const PHASES = [
  { name: 'ramp', minutes: 30 },
  { name: 'spike', minutes: 15 },
  { name: 'tail', minutes: 45 },
];

// How many times each happened in [ramp, spike, tail]
const ACTIONS = {
  appLoad: [472, 1112, 1072],
  plainPage: [2000, 744, 1152],
  signIn: [40, 64, 48],
  navigate: [528, 1032, 1224],
  eventPage: [616, 1280, 1888],
  markdownPreview: [392, 1112, 1432],
  scheduleGrid: [464, 896, 1280],
  scheduleData: [152, 232, 256],
  signupQueue: [432, 752, 1088],
  eventList: [568, 272, 928],
  cmsPage: [216, 344, 336],
  mySignups: [200, 352, 240],
  runHeader: [8, 272, 304],
  runSummary: [8, 168, 224],
  runSignups: [8, 136, 88],
  siteSearch: [8, 64, 144],
  reorderChoice: [392, 312, 696],
  createChoice: [160, 48, 104],
  deleteChoice: [24, 192, 160],
  createSignup: [8, 40, 56],
};

const graphqlDuration = new Trend('graphql_duration', true);
const graphqlErrors = new Counter('graphql_errors'); // refusals such as "already signed up" are expected

function total(phase) {
  return Object.values(ACTIONS).reduce((sum, counts) => sum + counts[phase], 0);
}

function seconds(phase) {
  return Math.max(1, Math.round(phase.minutes * 60 * MINUTES));
}

// One scenario for all three phases, so that the same people, already signed in, carry on from one to the next
function scenario() {
  const stages = PHASES.flatMap((phase, index) => {
    const target = Math.max(1, Math.round((total(index) / (phase.minutes * 60)) * RATE * 60));
    return [
      { target, duration: '0s' },
      { target, duration: `${seconds(phase)}s` },
    ];
  });
  // Enough people that the traffic is spread as widely as a crowd's, not repeated by a few
  const people = Math.min(USER_IDS.length, Number(__ENV.PEOPLE || 200));
  return {
    executor: 'ramping-arrival-rate',
    startRate: stages[0].target,
    timeUnit: '1m',
    stages,
    preAllocatedVUs: people,
    maxVUs: Math.min(USER_IDS.length, people * 2),
  };
}

function currentPhase() {
  let elapsed = (Date.now() - exec.scenario.startTime) / 1000;
  const index = PHASES.findIndex((phase) => (elapsed -= seconds(phase)) < 0);
  return index === -1 ? PHASES.length - 1 : index;
}

export const options = {
  scenarios: { round: scenario() },
  noCookiesReset: true, // each virtual user stays signed in, like a browser
  insecureSkipTLSVerify: !!__ENV.INSECURE, // for a local server's own certificate
  summaryTrendStats: ['med', 'p(95)', 'p(99)', 'max', 'count'],
  // These also make k6 report each phase separately. On the real night, GraphQL's p95 stayed under 500 ms.
  thresholds: Object.fromEntries(
    [
      ['http_req_failed', ['rate<0.01']],
      ['dropped_iterations', ['count<100']],
    ].concat(PHASES.map((phase) => [`graphql_duration{phase:${phase.name}}`, ['p(95)<1000']])),
  ),
};

// k6 only asks for compressed responses when told to, and browsers always do
function request(method, url, body, { headers = {}, ...params } = {}) {
  return http.request(method, url, body, { ...params, headers: { 'Accept-Encoding': 'gzip, br', ...headers } });
}

function get(url, params) {
  return request('GET', url, null, params);
}

function form(fields) {
  return Object.entries(fields)
    .map(([key, value]) => `${encodeURIComponent(key)}=${encodeURIComponent(value)}`)
    .join('&');
}

function jsonPost(url, body, headers, name) {
  return request('POST', url, JSON.stringify(body), {
    headers: { 'Content-Type': 'application/json', Accept: 'application/json', ...headers },
    tags: { name },
  });
}

// Signs in the way the app does: a password on the root site, then an OAuth code exchanged for tokens here
function signIn(userId) {
  const config = get(`${BASE_URL}/client_configuration`, { tags: { name: 'client_configuration' } }).json();
  const authUrl = __ENV.AUTH_URL || config.oidc_authorization_endpoint.match(/^https?:\/\/[^/]+/)[0];

  const tokens = get(`${authUrl}/authenticity_tokens`, { tags: { name: 'authenticity_tokens' } }).json();
  const signedIn = request(
    'POST',
    `${authUrl}/users/sign_in`,
    {
      authenticity_token: tokens.signIn,
      'user[email]': `success+user${userId}@simulator.amazonses.com`,
      'user[password]': PASSWORD,
    },
    { headers: { Accept: 'application/json' }, tags: { name: 'sign_in' } },
  );
  if (!check(signedIn, { 'signed in': (r) => r.status === 200 })) fail(`sign in failed: HTTP ${signedIn.status}`);

  const verifier = crypto.sha256(`${userId} ${Date.now()} ${Math.random()}`, 'base64rawurl');
  const redirectUri = `${BASE_URL}/oauth/callback`;
  const query = form({
    client_id: config.oauth_frontend_application_uid,
    redirect_uri: redirectUri,
    response_type: 'code',
    scope:
      'public openid email profile read_profile read_signups read_events read_conventions manage_profile manage_signups',
    nonce: verifier.slice(0, 16),
    state: verifier.slice(16, 32),
    code_challenge: crypto.sha256(verifier, 'base64rawurl'),
    code_challenge_method: 'S256',
  });
  const authorized = get(`${authUrl}/oauth/authorize?${query}`, {
    redirects: 0,
    tags: { name: 'oauth_authorize' },
  });
  const code = ((authorized.headers.Location || '').match(/[?&]code=([^&]+)/) || [])[1];
  if (!code) fail(`no authorization code: HTTP ${authorized.status}`);

  const exchanged = jsonPost(
    `${BASE_URL}/oauth_session/exchange`,
    { code, code_verifier: verifier, redirect_uri: redirectUri },
    { Origin: BASE_URL },
    'oauth_exchange',
  );
  if (!check(exchanged, { 'got a token': (r) => r.status === 200 })) fail(`exchange failed: HTTP ${exchanged.status}`);
  return { token: exchanged.json('access_token') };
}

function refresh(session) {
  const response = jsonPost(`${BASE_URL}/oauth_session/refresh`, {}, {}, 'oauth_refresh');
  if (response.status === 200) session.token = response.json('access_token');
}

// The app sends the queries it needs at the same moment as one batched request
function graphql(session, operations, retried) {
  const batch = operations.map(([operationName, variables]) => ({
    operationName,
    variables: variables || {},
    query: OPERATIONS[operationName].document,
  }));
  const name = operations.map(([operationName]) => operationName).join('+');
  const response = jsonPost(`${BASE_URL}/graphql`, batch, { Authorization: `Bearer ${session.token}` }, name);

  if (!retried && response.headers['X-Bearer-Token-Rejected'] === 'true') {
    refresh(session);
    return graphql(session, operations, true);
  }

  graphqlDuration.add(response.timings.duration, { name });
  if (!check(response, { 'graphql answered': (r) => r.status === 200 })) return [];

  const results = response.json();
  for (const result of results) {
    if (!result.errors) continue;
    graphqlErrors.add(1, { name });
    if (__ENV.VERBOSE) console.log(`${name}: ${result.errors[0].message}`);
  }
  return results.map((result) => result.data);
}

function pick(list) {
  return list[Math.floor(Math.random() * list.length)];
}

export function setup() {
  const session = signIn(USER_IDS[0]);
  const response = jsonPost(
    `${BASE_URL}/graphql`,
    { query: '{ conventionByRequestHost { starts_at ends_at } }' },
    { Authorization: `Bearer ${session.token}` },
    'setup',
  );
  const { starts_at: start, ends_at: finish } = response.json('data.conventionByRequestHost');
  const [data] = graphql(session, [['ScheduleGridEventsQuery', { start, finish }]]);
  const events = data.convention.events
    .filter((event) => event.runs.length > 0)
    .map((event) => ({ id: event.id, runIds: event.runs.map((run) => run.id) }));
  if (events.length === 0) fail('found no events with runs');

  return { start, finish, events };
}

// These live as long as the virtual user does
let session;
let profileId;
let pendingChoiceIds = [];
const createdChoiceIds = [];

function signupQueue() {
  const [data] = graphql(session, [['MySignupQueueQuery']]);
  const profile = data?.convention?.my_profile;
  if (!profile) return;
  profileId = profile.id;
  pendingChoiceIds = profile.signup_ranked_choices.filter((c) => c.state === 'pending').map((c) => c.id);
}

function createChoice(data) {
  const [result] = graphql(session, [['CreateSignupRankedChoice', { targetRunId: pick(pick(data.events).runIds) }]]);
  const id = result?.createSignupRankedChoice?.signup_ranked_choice?.id;
  if (id) createdChoiceIds.push(id);
}

const PERFORM = {
  appLoad() {
    get(`${BASE_URL}/`, { tags: { name: 'page' } });
    get(`${BASE_URL}/client_configuration`, { tags: { name: 'client_configuration' } });
    get(`${BASE_URL}/authenticity_tokens`, { tags: { name: 'authenticity_tokens' } });
    refresh(session);
    graphql(session, [['AppRootQuery'], ['AppRootLayoutQuery', { path: '/' }]]);
  },
  plainPage(data) {
    get(`${BASE_URL}/events/${pick(data.events).id}`, { tags: { name: 'page' } });
  },
  signIn() {
    http.cookieJar().clear(BASE_URL);
    session = signIn(USER_IDS[exec.vu.idInTest % USER_IDS.length]);
  },
  navigate(data) {
    graphql(session, [['AppRootLayoutQuery', { path: `/events/${pick(data.events).id}` }]]);
  },
  eventPage(data) {
    graphql(session, [['EventPageQuery', { eventId: pick(data.events).id }]]);
  },
  markdownPreview() {
    graphql(session, [['PreviewMarkdownQuery', { markdown: 'A **game** for [everyone](/).' }]]);
  },
  // The grid shows one convention day at a time
  scheduleGrid({ start, finish }) {
    const day = 24 * 60 * 60 * 1000;
    const days = Math.max(1, Math.ceil((Date.parse(finish) - Date.parse(start)) / day));
    const from = Date.parse(start) + Math.floor(Math.random() * days) * day;
    const variables = { start: new Date(from).toISOString(), finish: new Date(from + day).toISOString() };
    graphql(session, [['ScheduleGridEventsQuery', variables]]);
  },
  scheduleData() {
    graphql(session, [['ScheduleGridConventionDataQuery']]);
  },
  signupQueue,
  eventList() {
    const variables = { page: 1, pageSize: 20, sort: [{ field: 'title', desc: false }], filters: {} };
    graphql(session, [['EventListEventsQuery', variables]]);
  },
  cmsPage() {
    graphql(session, [['CmsPageQuery', { rootPage: true }]]);
  },
  mySignups() {
    if (!profileId) signupQueue();
    graphql(session, [['UserConProfileSignupsQuery', { id: profileId }]]);
  },
  runHeader(data) {
    const event = pick(data.events);
    graphql(session, [['RunHeaderRunInfoQuery', { eventId: event.id, runId: pick(event.runIds) }]]);
  },
  runSummary(data) {
    const event = pick(data.events);
    graphql(session, [['RunSignupSummaryQuery', { eventId: event.id, runId: pick(event.runIds) }]]);
  },
  runSignups(data) {
    const event = pick(data.events);
    graphql(session, [['RunSignupsTableSignupsQuery', { eventId: event.id, runId: pick(event.runIds) }]]);
  },
  siteSearch() {
    graphql(session, [['SiteSearchQuery', { query: pick(['the', 'love', 'night', 'school']) }]]);
  },
  reorderChoice() {
    if (pendingChoiceIds.length < 2) signupQueue();
    if (pendingChoiceIds.length < 2) return;
    const priority = 1 + Math.floor(Math.random() * pendingChoiceIds.length);
    graphql(session, [['UpdateSignupRankedChoicePriority', { id: pick(pendingChoiceIds), priority }]]);
    signupQueue();
  },
  createChoice,
  // Only deletes what this test added: the reset script can't bring back a person's own choices
  deleteChoice(data) {
    if (createdChoiceIds.length === 0) createChoice(data);
    const id = createdChoiceIds.pop();
    if (id) graphql(session, [['DeleteSignupRankedChoice', { id }]]);
  },
  createSignup(data) {
    graphql(session, [['CreateMySignup', { runId: pick(pick(data.events).runIds), noRequestedBucket: true }]]);
  },
};

export default function (data) {
  const phase = currentPhase();
  exec.vu.metrics.tags.phase = PHASES[phase].name;
  if (!session) PERFORM.signIn();

  let remaining = Math.random() * total(phase);
  const action = Object.keys(ACTIONS).find((key) => (remaining -= ACTIONS[key][phase]) < 0);
  PERFORM[action](data);
}
