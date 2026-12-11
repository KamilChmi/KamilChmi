/** Pure date-only/price rules; no JavaScript local-date or money floats. */
export const HOTEL_TIMEZONE = 'Europe/Warsaw';
export const MAX_STAY_NIGHTS = 30;
export const MAX_ADVANCE_DAYS = 730;
export type Stay = {arrival:string;departure:string;adults:number};
export type NightRate = {date:string;priceMinor:number};
export type RateInterval = {validFrom:string;validUntil:string;priceMinor:number;code:string};

export function validDate(value:string):boolean {
  if (!/^\d{4}-\d{2}-\d{2}$/.test(value)) return false;
  const date = new Date(`${value}T00:00:00.000Z`);
  return Number.isFinite(date.valueOf()) && date.toISOString().slice(0,10)===value;
}
export function utcDate(value:string):Date {
  if (!validDate(value)) throw new Error('INVALID_CALENDAR_DATE');
  return new Date(`${value}T00:00:00.000Z`);
}
export function dateString(value:Date):string {return value.toISOString().slice(0,10);}
export function addDays(value:string,days:number):string {
  if (!Number.isSafeInteger(days)) throw new Error('INVALID_DAY_OFFSET');
  const d=utcDate(value);d.setUTCDate(d.getUTCDate()+days);return dateString(d);
}
export function daysBetween(start:string,end:string):number {
  return Math.round((utcDate(end).getTime()-utcDate(start).getTime())/86400000);
}
export function enumerateNights(arrival:string,departure:string):string[] {
  const count=daysBetween(arrival,departure);
  if(count<1||count>MAX_STAY_NIGHTS)throw new Error('INVALID_STAY_LENGTH');
  return Array.from({length:count},(_,i)=>addDays(arrival,i));
}
export function hotelToday(now:Date=new Date(),timeZone:string=HOTEL_TIMEZONE):string {
  const parts=new Intl.DateTimeFormat('en-GB',{year:'numeric',month:'2-digit',day:'2-digit',timeZone}).formatToParts(now);
  const record=Object.fromEntries(parts.map(p=>[p.type,p.value]));
  return `${record.year}-${record.month}-${record.day}`;
}
export function validateStay(criteria:Stay,today:string):string|null {
  if(!validDate(criteria.arrival)||!validDate(criteria.departure))return 'Wprowadź prawidłowe daty pobytu.';
  if(criteria.arrival<today)return 'Data przyjazdu nie może być w przeszłości.';
  const days=daysBetween(criteria.arrival,criteria.departure);
  if(days<=0)return 'Data wyjazdu musi przypadać po przyjeździe.';
  if(days>MAX_STAY_NIGHTS)return `Maksymalna długość pobytu: ${MAX_STAY_NIGHTS} nocy.`;
  if(daysBetween(today,criteria.arrival)>MAX_ADVANCE_DAYS)return 'Termin jest zbyt odległy.';
  if(!Number.isInteger(criteria.adults)||criteria.adults<1||criteria.adults>6)return 'Wybierz od 1 do 6 gości.';
  return null;
}
/** Ranges are half-open: check-out never consumes a room-night. */
export function overlaps(aStart:string,aEnd:string,bStart:string,bEnd:string):boolean {
  return aStart<bEnd && bStart<aEnd;
}
export function priceNights(nights:string[],defaultMinor:number,rates:RateInterval[]):{currency:'PLN';nights:NightRate[];totalMinor:number} {
  if(!Number.isSafeInteger(defaultMinor)||defaultMinor<0)throw new Error('INVALID_PRICE');
  let total=0;
  const items=nights.map(date=>{
    const applicable=rates.filter(r=>r.validFrom<=date&&r.validUntil>date)
      .sort((a,b)=>b.validFrom.localeCompare(a.validFrom)||a.code.localeCompare(b.code));
    const priceMinor=applicable.length?applicable[0].priceMinor:defaultMinor;
    if(!Number.isSafeInteger(priceMinor)||priceMinor<0)throw new Error('INVALID_PRICE');
    total+=priceMinor;
    if(!Number.isSafeInteger(total))throw new Error('INVALID_PRICE_TOTAL');
    return {date,priceMinor};
  });
  return {currency:'PLN',nights:items,totalMinor:total};
}
