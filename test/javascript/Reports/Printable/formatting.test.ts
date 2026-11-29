import { beforeAll, describe, expect, it } from 'vitest';
import { DateTime } from 'luxon';

import getI18n, { i18n } from '../../../../app/javascript/setupI18Next';
import {
  formatCompactRunTime,
  formatDayHeading,
  formatList,
  formatRunDayAndTime,
  formatRunTime,
  groupRunsByConventionDay,
  runsForEachConventionDay,
} from '../../../../app/javascript/Reports/Printable/formatting';

const zone = 'America/New_York';
const time = (iso: string) => DateTime.fromISO(iso, { zone });

describe('printable report formatting', () => {
  beforeAll(async () => {
    await getI18n();
  });

  it('names midnight and noon on the events-by-time report', () => {
    expect(formatRunTime(time('2026-03-06T00:00:00'), i18n.t)).toEqual('midnight');
    expect(formatRunTime(time('2026-03-06T12:00:00'), i18n.t)).toEqual('noon');
    expect(formatRunTime(time('2026-03-06T12:30:00'), i18n.t)).toEqual('12:30pm');
    expect(formatRunTime(time('2026-03-06T09:00:00'), i18n.t)).toEqual('9:00am');
  });

  it('leaves the minutes off compact times that are on the hour', () => {
    expect(formatCompactRunTime(time('2026-03-06T21:00:00'), i18n.t)).toEqual('9pm');
    expect(formatCompactRunTime(time('2026-03-06T21:15:00'), i18n.t)).toEqual('9:15pm');
  });

  it('formats days', () => {
    expect(formatRunDayAndTime(time('2026-03-06T21:00:00'), i18n.t)).toEqual('Fri 9:00pm');
    expect(formatDayHeading(time('2026-03-06T21:00:00'), i18n.t)).toEqual('Friday, March 06');
  });

  it('joins lists as a sentence', () => {
    expect(formatList(['A', 'B', 'C'], 'en')).toEqual('A, B, and C');
  });

  it('lists runs before 6am with the previous day, in the convention time zone', () => {
    const runs = [
      { starts_at: '2026-03-07T01:00:00Z' }, // 8pm Friday
      { starts_at: '2026-03-07T10:00:00Z' }, // 5am Saturday
      { starts_at: '2026-03-07T11:00:00Z' }, // 6am Saturday
    ];

    const groups = groupRunsByConventionDay(runs, zone);

    expect(groups.map((group) => [group.day.toISODate(), group.runs.length])).toEqual([
      ['2026-03-06', 2],
      ['2026-03-07', 1],
    ]);
  });

  it('lists every day of the convention, including ones with nothing scheduled', () => {
    const runs = [{ starts_at: '2026-03-07T05:00:00-05:00' }, { starts_at: '2026-03-07T06:00:00-05:00' }];

    const days = runsForEachConventionDay(runs, '2026-03-06T18:00:00-05:00', '2026-03-08T17:00:00-04:00', zone);

    expect(days.map((day) => [day.day.toISODate(), day.runs.length])).toEqual([
      ['2026-03-06', 1],
      ['2026-03-07', 1],
      ['2026-03-08', 0],
    ]);
  });
});
