# Product

<!-- impeccable:product-schema 1 -->

## Platform

adaptive

## Users

Homease has three confirmed user types. Customers in Islamabad and Rawalpindi need a household visit such as plumbing, electrical work, AC maintenance, or cleaning. They compare verified independent providers by category, area, fixed price, and rating, then request a booking and follow its status. Service providers register, keep a professional profile, set offerings and covered areas, and accept or reject incoming requests. The administrator uses a web portal to verify providers, manage service types, monitor bookings and reviews, and record issue notes.

Guests may browse verified listings and profiles. Login is required to book.

## Product Purpose

Homease is a Final Year Project (CSSE4183) that gives people a booking record for household services instead of relying only on personal references, social media groups, classified ads, or phone numbers. Success means a customer can find a verified provider, request a timed booking at the offering’s fixed price, follow a timestamped status timeline, and review a completed job; a provider can manage work without overlapping accepted bookings; and an admin can verify providers and moderate the platform. Evaluation targets in the proposal include at least 30 documented test cases, a concurrency test that yields exactly one Accepted booking, a permission test that rejects every unauthorized request in the permission outline, and a usability test with a System Usability Scale score of 68 or higher.

## Positioning

Homease is a comparison marketplace for independent, admin-verified providers. A neighboring company-managed service can book a technician through the company; it cannot truthfully claim that the customer compares each independent provider’s own profile, fixed price, and reviews, then books that provider directly. Trust on Homease means an admin has seen one identity document image. It is not a skill test or a trade licence.

## Operating Context

Customers and providers use the Flutter Android app. The administrator uses a Flutter Web portal in a desktop browser. The first service region is Islamabad and Rawalpindi, with a fixed list of sectors and areas (for example F-10, G-9, Bahria Town, Saddar). Times are stored and shown in Asia/Karachi. Payment is cash on service. The interface language is English. Demonstration uses seed data, including unverified and verified providers; demo data never uses a real identity document.

A customer chooses an offering, date, start time, area, full address, and notes. The provider accepts or rejects. While a booking is Pending, the provider sees the service, date, time, area, and notes. The full address and phone number appear only after Accept. Cancellation requires a reason. After Completed, the customer may leave one review.

## Capabilities and Constraints

Confirmed stack: Flutter and Dart, Riverpod, and later Supabase for Auth (email and password), PostgreSQL, Storage, Row Level Security, and SQL booking logic. The current `main` branch holds the project README. A Flutter mock-data prototype exists on `feature/frontend-usecase-blueprint` and is not the product baseline for booking rules.

In-scope capabilities from the revised proposal:

- Role-based access for customer, provider, and admin. Anyone may read the public catalogue; a user may read and change their own private data; a provider may read assigned bookings under the Pending visibility rule; the admin may read platform-wide data. The first admin account is created in the database; the public apps cannot create an admin.
- Admin-managed service types: plumbing, electrical, AC, and cleaning.
- Provider profile, offerings with a fixed price and estimated duration, and service areas from the fixed list. An unverified provider can log in and prepare a profile, but does not appear in public search until approved.
- Provider verification from one identity document image in private storage, readable only by the admin. When the admin approves or rejects, the image is deleted. Only verified status, date, and admin ID are kept.
- Search by service type and area; sort by fixed price or average rating.
- One booking lifecycle with five statuses: Pending, Accepted, Rejected, Completed, and Cancelled. The admin monitors bookings and does not change status.
- Agreed price and duration are copied onto the booking at request time. Only Accepted bookings occupy the provider’s calendar. Two Accepted bookings of the same provider may touch and may not overlap. The database rejects an overlapping accept.
- Ratings and reviews after Completed bookings, one review per booking. The admin can hide a review; a hidden review does not count toward the average.
- Issue reports on Accepted or Completed bookings, resolved by an admin note. Booking status does not change because of the report.
- A provider no-show mark sets the booking to Cancelled with reason “no-show”, and the customer receives one strike. Three strikes allow the admin to suspend the customer. A suspended customer cannot create new bookings.
- In-app notification list only, for the events named in the proposal.
- Admin portal: users, provider verification, service types, bookings, review hiding, customer suspension after three no-show strikes, and three charts (bookings by status, providers by verification state, reviews currently hidden).

Out of scope: online payment, live GPS and maps, real-time chat, AI matching, push and email, quotations, a customer-facing website, iOS, nationwide deployment, travel buffers, and provider working-hour calendars.

Optional, and only after the core booking path works: rule-based Recommended sorting, and automatic expiry of unanswered requests after 24 hours.

Open: accessibility standard is not established. The Flutter prototype on the feature branch treats no-show as a separate flag; that branch is not the confirmed rule.

## Brand Commitments

The product name is Homease. The interface language is English. No logo system, voice guide, or other brand assets are confirmed on `main`.

## Evidence on Hand

- Project README on `main`: `README.md`
- Revised proposal: Project store `docs/homease-proposal-revised.md`
- Flutter mock prototype and UML use cases on `feature/frontend-usecase-blueprint` (not merged to `main`)

Do not fabricate testimonials, live usage numbers, real identity documents, real customer personal data, or press.

## Product Principles

- Keep one booking lifecycle with clear rules about who can change status.
- Let customers compare independent verified providers by profile, fixed price, and reviews.
- Hide full address and phone until the provider accepts.
- Treat cash-on-service risk with saved agreed prices, issue notes, and no-show strikes.
- Keep the first release small: Islamabad and Rawalpindi, four service types, English, Android app plus admin web.
