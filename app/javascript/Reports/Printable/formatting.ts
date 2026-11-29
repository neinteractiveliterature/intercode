import { TFunction } from 'i18next';
import { DateTime } from 'luxon';

import { formatLCM, getDateTimeFormat, timeIsOnTheHour } from '../../TimeUtils';

// Times of day, as on the events-by-time report
export function formatRunTime(time: DateTime, t: TFunction): string {
  if (timeIsOnTheHour(time) && time.hour === 0) {
    return formatLCM(time, getDateTimeFormat('midnight', t));
  }

  if (timeIsOnTheHour(time) && time.hour === 12) {
    return formatLCM(time, getDateTimeFormat('noon', t));
  }

  return formatLCM(time, getDateTimeFormat('shortTime', t));
}

export function formatCompactRunTime(time: DateTime, t: TFunction): string {
  return formatLCM(time, getDateTimeFormat(time.minute === 0 ? 'shortHour' : 'shortTime', t));
}

export function formatRunDayAndTime(time: DateTime, t: TFunction): string {
  return formatLCM(time, getDateTimeFormat('shortWeekdayTime', t));
}

export function formatDayHeading(day: DateTime, t: TFunction): string {
  return day.toFormat(getDateTimeFormat('longWeekdayMonthDayPadded', t));
}

export function formatList(items: string[], language: string): string {
  return new Intl.ListFormat(language, { type: 'conjunction' }).format(items);
}

type Timed = { starts_at: string };

// Splits runs into days that end at 6am, so that late-night runs are listed with the evening they follow. The runs must
// already be in order of start time.
export function groupRunsByConventionDay<T extends Timed>(
  runs: T[],
  timezoneName: string,
): { day: DateTime; runs: T[] }[] {
  const groups = new Map<string, { day: DateTime; runs: T[] }>();

  runs.forEach((run) => {
    const startsAt = DateTime.fromISO(run.starts_at, { zone: timezoneName });
    const day = startsAt.minus({ days: startsAt.hour < 6 ? 1 : 0 }).startOf('day');
    const key = day.toISODate() ?? '';
    const group = groups.get(key) ?? { day, runs: [] };
    group.runs.push(run);
    groups.set(key, group);
  });

  return [...groups.values()].sort((a, b) => a.day.toMillis() - b.day.toMillis());
}

// Every day of the convention, with the runs starting during it. The first day starts at midnight, and each day ends at
// 6am the following morning.
export function runsForEachConventionDay<T extends Timed>(
  runs: T[],
  conventionStart: string,
  conventionEnd: string,
  timezoneName: string,
): { day: DateTime; runs: T[] }[] {
  const end = DateTime.fromISO(conventionEnd, { zone: timezoneName });
  const days: { day: DateTime; runs: T[] }[] = [];
  let currentDay = DateTime.fromISO(conventionStart, { zone: timezoneName }).startOf('day');

  while (currentDay < end) {
    const dayStart = currentDay;
    const dayEnd = dayStart.plus({ days: 1 }).set({ hour: 6, minute: 0, second: 0, millisecond: 0 });
    days.push({
      day: dayStart,
      runs: runs.filter((run) => {
        const startsAt = DateTime.fromISO(run.starts_at, { zone: timezoneName });
        return startsAt >= dayStart && startsAt < dayEnd;
      }),
    });
    currentDay = dayEnd;
  }

  return days;
}
