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

[![Public Tatra Grand Resort demonstration homepage](https://chmwebstudio.pl/images/portfolio/chm644-live-tatra-grand-resort.png)](https://tatra-grand-resort-portfolio-demo.vercel.app/)

## Evidence and limits

The linked public frontend demonstrates the interface. The local engineering scope is documented independently. The historical Vercel build is a separate presentation, not a live reservation service. No real reservations, payments, email confirmations or channel-manager integration are claimed. No private admin data is reproduced here.

[Open the public resort demo](https://tatra-grand-resort-portfolio-demo.vercel.app/) · [Back to profile](../README.md)
