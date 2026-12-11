import assert from 'node:assert/strict';
import test from 'node:test';
import { addDays, daysBetween, enumerateNights, hotelToday, overlaps, priceNights, validDate, validateStay } from '../src/booking-core.ts';
import { monthCells, selectCalendarDate, shiftMonth, unavailableNightInside } from '../src/calendar-core.ts';

const today = '2028-02-01';
const range = { arrival: '2028-02-28', departure: '' };
const empty = { arrival: '', departure: '' };

test('Gregorian leap days and month rollover', () => {
  assert.equal(validDate('2028-02-29'), true);
  assert.equal(validDate('2000-02-29'), true);
  assert.equal(validDate('1900-02-29'), false);
  assert.deepEqual(enumerateNights('2028-02-28', '2028-03-02'), ['2028-02-28', '2028-02-29', '2028-03-01']);
  assert.equal(monthCells('2028-02-15').filter(Boolean).length, 29);
  assert.equal(shiftMonth('2027-12-19', 1), '2028-01-01');
});

test('rejects invalid ISO dates and invalid stays', () => {
  for (const bad of ['2027-02-29', '2028-04-31', '2028-13-01', '2028-2-01', '2028-02-01T00:00:00Z']) {
    assert.equal(validDate(bad), false);
  }
  assert.throws(() => addDays('2028-02-30', 1), /INVALID_CALENDAR_DATE/);
  assert.throws(() => enumerateNights('2028-03-02', '2028-03-01'), /INVALID_STAY_LENGTH/);
  assert.throws(() => enumerateNights('2028-03-02', '2028-03-02'), /INVALID_STAY_LENGTH/);
  assert.notEqual(validateStay({ ...range, departure: '2028-03-02', adults: 7 }, today), null);
  assert.equal(validateStay({ ...range, departure: '2028-03-02', adults: 2 }, today), null);
});

test('spring DST does not reduce Warsaw civil-night count', () => {
  assert.equal(daysBetween('2026-03-28', '2026-03-31'), 3);
  assert.equal(hotelToday(new Date('2026-03-28T23:05:00Z')), '2026-03-29');
  assert.equal(hotelToday(new Date('2026-03-29T22:05:00Z')), '2026-03-30');
});

test('autumn DST does not add a night to the stay', () => {
  assert.equal(daysBetween('2026-10-24', '2026-10-27'), 3);
  assert.deepEqual(enumerateNights('2026-10-24', '2026-10-27'), ['2026-10-24', '2026-10-25', '2026-10-26']);
  assert.equal(hotelToday(new Date('2026-10-25T22:05:00Z')), '2026-10-25');
});

test('overlap is symmetric; adjacent stays do not overlap', () => {
  assert.ok(overlaps('2028-03-01', '2028-03-05', '2028-03-04', '2028-03-06'));
  assert.ok(overlaps('2028-03-04', '2028-03-06', '2028-03-01', '2028-03-05'));
  assert.equal(overlaps('2028-03-01', '2028-03-05', '2028-03-05', '2028-03-06'), false);
  assert.equal(overlaps('2028-03-05', '2028-03-06', '2028-03-01', '2028-03-05'), false);
});

test('season with latest start wins, then rate code; end is exclusive', () => {
  const rates = [
    { validFrom: '2028-03-01', validUntil: '2028-03-10', priceMinor: 2000, code: 'early' },
    { validFrom: '2028-03-04', validUntil: '2028-03-06', priceMinor: 3200, code: 'z' },
    { validFrom: '2028-03-04', validUntil: '2028-03-06', priceMinor: 3000, code: 'a' },
  ];
  const nights = ['2028-02-29', '2028-03-03', '2028-03-04', '2028-03-06', '2028-03-10'];
  const expected = { currency: 'PLN', nights: nights.map((date, i) => ({ date, priceMinor: [1000, 2000, 3000, 2000, 1000][i] })), totalMinor: 9000 };
  assert.deepEqual(priceNights(nights, 1000, rates), expected);
  assert.deepEqual(priceNights(nights, 1000, [...rates].reverse()), expected);
});

test('a blocked date may be checkout, not a consumed night', () => {
  const blocked = new Set(['2028-02-29']);
  assert.equal(unavailableNightInside('2028-02-28', '2028-03-01', blocked), true);
  assert.equal(unavailableNightInside('2028-02-28', '2028-02-29', blocked), false);
  assert.deepEqual(selectCalendarDate(empty, '2028-02-29', today, blocked).range, empty);
  assert.deepEqual(selectCalendarDate(range, '2028-03-01', today, blocked).range, range);
  assert.deepEqual(selectCalendarDate(range, '2028-02-29', today, blocked).range, { arrival: '2028-02-28', departure: '2028-02-29' });
});

test('30-night and 730-day boundaries are enforced', () => {
  assert.equal(enumerateNights('2028-02-01', '2028-03-02').length, 30);
  assert.throws(() => enumerateNights('2028-02-01', '2028-03-03'), /INVALID_STAY_LENGTH/);
  assert.equal(selectCalendarDate(empty, addDays(today, 730), today, new Set()).range.arrival, addDays(today, 730));
  assert.deepEqual(selectCalendarDate(empty, addDays(today, 731), today, new Set()).range, empty);
});

test('prices must be non-negative safe integers', () => {
  assert.throws(() => priceNights(['2028-02-29'], 1.2, []), /INVALID_PRICE$/);
  assert.throws(() => priceNights(['2028-02-29'], -1, []), /INVALID_PRICE$/);
  assert.throws(() => priceNights(['2028-02-29'], 1000, [{
    validFrom: '2028-02-28', validUntil: '2028-03-01', priceMinor: -1, code: 'invalid',
  }]), /INVALID_PRICE$/);
});

test('price sum rejects unsafe integer overflow', () => {
  assert.equal(priceNights(['2028-02-29'], Number.MAX_SAFE_INTEGER, []).totalMinor, Number.MAX_SAFE_INTEGER);
  assert.throws(() => priceNights(['2028-02-28', '2028-02-29'], Number.MAX_SAFE_INTEGER, []), /INVALID_PRICE_TOTAL/);
});
