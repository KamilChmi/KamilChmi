import { enumerateNights, priceNights, validateStay } from '../src/booking-core.ts';

const today = '2028-03-01';
const stay = { arrival: '2028-04-14', departure: '2028-04-17', adults: 2 };
const problem = validateStay(stay, today);
if (problem) throw new Error(problem);

const quote = priceNights(enumerateNights(stay.arrival, stay.departure), 42_000, [
  { code: 'spring-demo', validFrom: '2028-04-15', validUntil: '2028-04-17', priceMinor: 49_000 },
]);
console.log(JSON.stringify(quote, null, 2));
