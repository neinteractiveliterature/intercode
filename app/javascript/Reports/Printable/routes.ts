import { layout, route } from '@react-router/dev/routes';

// The printable reports, which are rendered without the CMS layout so that there's no navigation bar to print
export default layout('routeModules/errorBoundaryLayout.ts', { id: 'PrintableReportsErrorBoundary' }, [
  layout('Reports/authorizationGuard.ts', { id: 'PrintableReportsGuard' }, [
    route('/reports/events_by_time', 'Reports/Printable/EventsByTime.tsx'),
    route('/reports/per_event', 'Reports/Printable/PerEvent.tsx'),
    route('/reports/per_room', 'Reports/Printable/PerRoom.tsx'),
    route('/reports/per_user', 'Reports/Printable/PerUser.tsx'),
    route('/reports/user_con_profiles/:userConProfileId', 'Reports/Printable/SingleUser.tsx'),
    route('/reports/volunteer_events', 'Reports/Printable/VolunteerEvents.tsx'),
  ]),
]);
