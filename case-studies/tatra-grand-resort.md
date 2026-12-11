# Tatra Grand Resort — booking systems

**Original demonstration for a fictional resort · Website and separate local booking application**

## Engineering challenge

Room browsing should stay simple, while the server owns availability and price. Two overlapping requests must not both reserve the same room.

## What I built

The public presentation shows six accommodation categories and a four-stage booking flow. The separate local implementation checks dates and occupancy, calculates the price server-side, and records bookings with PostgreSQL and Prisma. The documented admin scope includes authentication, an occupancy calendar, reservation changes, room blocks and an audit log.

~~~text
Dates and party → availability → room choice → server quote
→ transaction and conflict check → booking record → admin calendar
~~~

<img src="../assets/evidence/tatra-s0853-hotel-home.webp" width="620" alt="Tatra public demo homepage">

<img src="../assets/evidence/tatra-s0853-booking-calendar.webp" width="540" alt="Tatra public demo stay date picker">

<img src="../assets/evidence/tatra-s0853-booking-summary.webp" width="540" alt="Tatra public demo showing illustrative prices and the selected stay">

### Local administration

<img src="../assets/evidence/tatra-admin-dashboard-s081.webp" width="620" alt="Local administration dashboard with an empty fictional database">

This capture comes from the separate local admin build with an empty fictional database. It is not accessible through the public demo and does not show real guests.

[Run the extracted date, calendar and pricing rules](../engineering-samples/hotel-booking-core/README.md).

## Evidence and limits

The linked public frontend demonstrates the interface. The local engineering scope is documented independently. The historical Vercel build is a separate presentation, not a live reservation service. No real reservations, payments, email confirmations or channel-manager integration are claimed. No private admin data is reproduced here.

[Open the public resort demo](https://tatra-grand-resort-portfolio-demo.vercel.app/) · [Back to profile](../README.md)
