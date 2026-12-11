/** Hotel-local date-only range selection; all calendar strings are ISO YYYY-MM-DD. */
import {addDays,daysBetween,validDate,MAX_STAY_NIGHTS,MAX_ADVANCE_DAYS} from './booking-core.ts';
export type CalendarDayState='HAS_CAPACITY'|'FULLY_BLOCKED';
export type CalendarRange={arrival:string;departure:string};
export type CalendarSelection={range:CalendarRange;message:string};
export function monthStart(date:string):string {
 if(!validDate(date))throw new Error('INVALID_MONTH');
 return date.slice(0,7)+'-01';
}
export function shiftMonth(month:string,offset:number):string{
 if(!validDate(month)||!Number.isInteger(offset)||Math.abs(offset)>120)throw new Error('INVALID_MONTH');
 const d=new Date(`${monthStart(month)}T00:00:00Z`);
 d.setUTCMonth(d.getUTCMonth()+offset);
 return d.toISOString().slice(0,10);
}
export function monthCells(month:string):(string|null)[]{
 const start=monthStart(month);const year=Number(start.slice(0,4));const m=Number(start.slice(5,7));
 const weekday=(new Date(`${start}T00:00:00Z`).getUTCDay()+6)%7;
 const days=new Date(Date.UTC(year,m,0)).getUTCDate();
 return [...Array.from({length:weekday},()=>null),...Array.from({length:days},(_,i)=>addDays(start,i))];
}
export function unavailableNightInside(start:string,end:string,blocked:ReadonlySet<string>):boolean{
 if(!validDate(start)||!validDate(end)||end<=start)return false;
 for(let date=start;date<end;date=addDays(date,1))if(blocked.has(date))return true;
 return false;
}
export function selectCalendarDate(range:CalendarRange,clicked:string,today:string,blocked:ReadonlySet<string>):CalendarSelection{
 if(!validDate(clicked)||clicked<today||daysBetween(today,clicked)>MAX_ADVANCE_DAYS)return {range,message:'Wybierz datę w dostępnym terminie.'};
 const {arrival,departure}=range;
 // Arrival consumes a night; a blocked day can still be a departure boundary.
 if(!arrival||departure||clicked<=arrival){
  if(blocked.has(clicked))return {range,message:'W tej dobie wszystkie pokoje są zajęte lub zablokowane. Wybierz inny przyjazd.'};
  return {range:{arrival:clicked,departure:''},message:'Teraz wybierz dzień wyjazdu.'};
 }
 const count=daysBetween(arrival,clicked);
 if(count>MAX_STAY_NIGHTS)return {range,message:`Możesz zaplanować maksymalnie ${MAX_STAY_NIGHTS} nocy.`};
 if(unavailableNightInside(arrival,clicked,blocked))return {range,message:'Zakres zawiera dobę bez dostępnych pokoi. Wybierz inne daty.'};
 return {range:{arrival,departure:clicked},message:`Wybrano ${count} ${count===1?'noc':count<5?'noce':'nocy'}. Dostępność całego pobytu potwierdzi dopiero serwer.`};
}
