# Homease

Homease is a CSSE4183 Final Year Project: a home-services booking and management system for Islamabad and Rawalpindi.

Customers compare independent, admin-verified providers by service type, area, fixed price, and rating, then request a timed booking. Providers manage profiles, offerings, coverage, and incoming requests. An administrator verifies providers, manages service types, and monitors bookings and reviews.

**Students:** Saif Haider Khan (R1F23UBSCS066), Talha Rehan (R1F23UBSCS116)  
**Supervisor:** Prof. Hamza Niaz  
**Repository:** https://github.com/FYP-1/homease

## Current baseline

The first-version proposal is finalized. It is the requirements baseline for the SRS.

- Search is by service type: plumbing, electrical, AC, and cleaning.
- Payment is cash on service.
- Booking uses five statuses: Pending, Accepted, Rejected, Completed, and Cancelled.
- Only Accepted bookings occupy a provider’s calendar. Overlap is rejected in the database.
- While a booking is Pending, the provider sees the customer’s name, service, date, time, area, and notes. Full address and phone appear after Accept.
- Verification uses one CNIC front image. Verified means an admin has seen that image. It is not a skill test.

## Stack

| Layer | Technology |
| --- | --- |
| Customer and provider app | Flutter and Dart, Android 8.0 or later |
| Admin portal | Flutter Web, desktop browsers |
| Backend | Supabase: Auth, PostgreSQL, Storage, Row Level Security, SQL functions |
| State management | Riverpod |

## Documentation

| Document | Path |
| --- | --- |
| Final project proposal (PDF) | [`docs/proposal/Homease-Project-Proposal-Final.pdf`](docs/proposal/Homease-Project-Proposal-Final.pdf) |
| Final project proposal (Markdown) | [`docs/proposal/Homease-Project-Proposal-Final.md`](docs/proposal/Homease-Project-Proposal-Final.md) |
| First-version scope freeze (PDF) | [`docs/proposal/Homease-V1-Scope-Freeze.pdf`](docs/proposal/Homease-V1-Scope-Freeze.pdf) |
| First-version scope freeze (Markdown) | [`docs/proposal/Homease-V1-Scope-Freeze.md`](docs/proposal/Homease-V1-Scope-Freeze.md) |
| Software Requirements Specification (PDF) | [`docs/srs/Homease-SRS.pdf`](docs/srs/Homease-SRS.pdf) |
| Software Requirements Specification (Markdown) | [`docs/srs/Homease-SRS.md`](docs/srs/Homease-SRS.md) |
| Software Design Document (PDF) | [`docs/sdd/Homease-SDD.pdf`](docs/sdd/Homease-SDD.pdf) |
| Software Design Document (Markdown) | [`docs/sdd/Homease-SDD.md`](docs/sdd/Homease-SDD.md) |
| Screen designs | [`docs/screens/`](docs/screens/) |

`main` currently holds the project documentation. Application source is added in later increments. A Flutter mock-data prototype exists on `feature/frontend-usecase-blueprint` and is not the booking-rule baseline.

## Out of the first version

Online payment, maps, chat, AI matching, push and email notifications, quotations, a customer website, iOS, nationwide deployment, travel buffers, and provider working-hour calendars.

## Security

Do not commit secrets, `.env` files, service-role keys, real identity documents, or real customer personal data.
