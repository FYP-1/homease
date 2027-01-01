# Homease: Project Proposal

**Project Title:** Homease – Design and Development of a Home Services Booking and Management System with a Mobile App and an Admin Web Portal

**Course:** CSSE4183 – Final Year Project

**Student Name / Roll No.:** Saif Haider Khan / R1F23UBSCS066, Talha Rehan / R1F23UBSCS116

**Team Size:** 2 members

**Supervisor:** Prof. Hamza Niaz

**Submission Date:** 04/12/2026

**Status:** Final first-version proposal. Scope and the rules needed before the SRS are locked in this document.

---

## 1. Introduction

Homease is a mobile application, supported by an admin web portal, that connects people who need household services with professional service providers. The first version covers two groups of work: home maintenance and repair, and cleaning. Customers search by service type: plumbing, electrical, AC, and cleaning. The two groups are labels for the admin. The customer app searches by service type, not by group. The admin can add further service types later as data.

The system works in the domain of online service marketplaces. It has three types of users. Customers and service providers use the Flutter mobile app. Customers browse verified providers, compare profiles, fixed prices and ratings, and submit booking requests. Providers register, build a profile, define their offerings and the areas they cover, and accept or reject incoming requests. The administrator uses a web portal to verify providers, manage service types, and monitor bookings, reviews and platform activity.

The project focuses on a reliable and well-structured booking workflow rather than a large number of features. Every booking follows one lifecycle with clear rules about who can change its status. The database prevents overlapping accepted bookings for the same provider. The initial deployment is planned for Islamabad and Rawalpindi.

## 2. Problem Statement

In Islamabad and Rawalpindi, many people find plumbers, electricians, cleaners and other household service providers through personal references, social media groups, classified ads or phone numbers. Company-managed apps such as Mahir Company already operate in these cities. They book a service through the company. They do not give the customer a simple way to compare independent providers side by side, with each provider’s own profile, fixed price and reviews.

Appointments arranged by phone or message often leave no booking record, no status tracking and no structured way to handle cancellations or complaints. Customers cannot easily compare providers, and independent providers have little means of building a visible reputation from completed jobs.

Homease addresses that gap: a comparison marketplace for independent, admin-verified providers, with booking records, a status timeline and reviews tied to completed bookings.

## 3. Objectives

- Develop a Flutter mobile app for customers and providers and a Flutter Web portal for the admin, with role-based access for three user types, using Supabase Auth with email and password [2], [5] and database-level Row Level Security [3]. Access follows this rule: anyone may read the public catalogue; a user may read and change their own private data; a provider may read bookings assigned to them; the admin may read platform-wide data.
- Support plumbing, electrical, AC and cleaning, managed by the admin, with search by service type and area, and sorting by price or rating.
- Implement one booking lifecycle with five statuses (Pending, Accepted, Rejected, Completed and Cancelled), a timestamped status timeline, and database-enforced prevention of overlapping Accepted bookings for the same provider, based on each booking’s start time and the duration copied onto the booking.
- Provide provider verification from one CNIC front image, so that only providers approved by the admin appear in public listings.
- Implement ratings and reviews, limited to one review per completed booking, with automatic calculation of provider rating averages. The admin can hide or unhide a review; a hidden review does not count toward the average.
- Provide an admin web portal for viewing users, verifying providers, managing service types, monitoring bookings and hiding reviews, with three charts: bookings by status, providers by verification state, and reviews currently hidden.
- Deliver a mobile app that runs on Android 8.0 or later and an admin portal that works in desktop browsers, and validate all core use cases through at least 30 documented test cases, including role and permission tests drawn from the permission outline in Section 5.
- Evaluate the system with measurable results: a concurrency test in which at least 100 simultaneous accept requests for overlapping Pending bookings of one provider produce exactly one Accepted booking; a permission test in which every unauthorized request in the permission outline is rejected; and a usability test with at least 8 participants, including at least 2 real service providers, reporting the task completion rate and a System Usability Scale score [11] of 68 or higher.

## 4. Scope

### In scope

- User registration, login, logout and password reset with email and password for customers and providers (mobile app) and login for the admin (web portal). Email confirmation is not required in the first version, so demonstration accounts can sign in at once. One account has one role. Role-based authorization is enforced in the database. The first admin account is created once in the database before demonstration; the public apps cannot create an admin.
- Registration fields: customer and provider each give full name, email, password and phone number. The admin account has email and password.
- Admin-managed service types: plumbing, electrical, AC and cleaning. Each type belongs to one of the two groups named in Section 1. The admin may add, rename or disable a type. A disabled type leaves search and cannot be used for a new offering. Existing offerings and bookings keep that type. Types are not deleted in the first version.
- Provider registration, profile management (photo, description, experience), service offerings with a fixed price in PKR and an estimated duration, and selection of service areas from the fixed list in Section 5, all in the mobile app. An unverified provider can log in, edit the profile, add offerings and upload the identity image. The provider does not appear in public search until the admin approves the account. A rejected provider may upload a new image and apply again.
- Provider verification by the admin from one CNIC front image. The file is kept in private storage, readable only by the admin. When the admin records approve or reject, the image is deleted. Deletion does not depend on the admin screen staying open. Only the verified status, date and admin ID are kept. If the image is unreadable, the admin rejects it and the provider may upload again. Demo data never uses a real identity document.
- Provider search by service type and area, with sorting by the lowest visible matching offering price for that type, or by the provider’s average rating. A provider with no visible reviews is shown as “No ratings yet” and sorts as rating 0.
- Provider profile pages showing offerings, fixed prices, ratings and visible reviews.
- Booking management: the customer chooses an offering, date, start time, area, full address and notes. The start time must be in the future, on a 30-minute mark, and no more than 14 days ahead. The area must be one the provider covers. The agreed price is copied from the offering’s fixed price and saved on the booking. The duration is copied from the offering onto the booking. The provider accepts or rejects. Status changes follow the lifecycle in Section 5. Cancellation requires a free-text reason. Booking history is kept.
- While a booking is Pending, the provider sees the customer’s full name, the service, date, time, area and notes. The full address and phone number appear only after Accept. The booking form tells the customer not to put the street address or phone number in the notes.
- Duration-based conflict prevention: only Accepted bookings occupy the provider’s calendar. The end time is the start time plus the duration copied onto the booking. Two Accepted bookings of the same provider may touch (one ends when the next starts) and may not overlap. All times use Asia/Karachi. The first version has no travel buffer and no working hours; a provider who cannot take a requested time rejects the request.
- Booking timeline showing every status change.
- Trust indicators for providers: verified badge, average rating and completed jobs. Completed jobs means the number of bookings with status Completed. Verified means an admin has seen the CNIC front image. It is not a skill test or a trade licence.
- Dispute and no-show handling for cash payments, without extra booking statuses. A customer or provider may report an issue on an Accepted or Completed booking, and the customer may report an issue on a Cancelled booking whose reason is “no-show”. Each report is one required text field. A booking may have more than one report. The reporter and the admin can read a report. The admin records a resolution note. The booking status does not change because of the report. After the start time, while the booking is still Accepted, the provider may mark a customer no-show; the booking becomes Cancelled with reason “no-show”, and the customer receives one strike. Only that no-show action may set the reason “no-show”. Three strikes allow the admin to suspend the customer; suspension is not automatic. A suspended customer cannot create new bookings. The customer may report the no-show as an issue; the admin’s note is the record of that review.
- A simple in-app notification list (no push or email) for: a new Pending request (provider); Accept, Reject, Complete or Cancel (the other party); verification approve or reject (provider); issue resolved (the person who reported it); account suspended (the customer). A provider may miss a request until the app is opened.
- Ratings and reviews after Completed bookings, one review per booking. The rating is a whole number from 1 to 5. The written comment is optional. A Completed booking may still be reviewed after an issue is reported. The admin can hide or unhide a review. A hidden review is not shown on the public profile and does not count toward the average. The customer cannot edit a review after submit.
- Admin web portal: view users, suspend a customer after three no-show strikes, unsuspend a customer, verify providers, manage service types, monitor bookings, hide and unhide reviews, and show the three charts named in Section 3.
- Seed data to demonstrate the system with realistic providers, bookings and reviews, including unverified and verified providers, an overlap rejection, a hidden review, a reported issue and a no-show strike.

### Optional, if time permits

These stay out of the core plan. Work on them starts only after the booking lifecycle, access rules and identity-image deletion already work.

- Rule-based “Recommended” sorting using rating and completed jobs.
- Automatic expiry of booking requests that the provider does not answer within 24 hours, using a scheduled database job. If this is built, it adds an Expired status and the lifecycle is updated to match.

### Out of scope

- Online payment integration (payment is cash on service; this gives no payment guarantee, so the project relies on the saved agreed price, issue reports and no-show strikes instead).
- Live GPS tracking and map-based provider search.
- Real-time chat, AI-based provider matching, push and email notifications, and a quotation flow for custom-priced services (possible future work).
- A customer-facing website (customers and providers use the mobile app) and an iOS release of the app.
- Operating a physical home-services business or employing providers directly.
- Nationwide deployment.
- Travel time between areas, and provider working-hour calendars.
- Dual-role accounts, email confirmation, and deletion of service types.

## 5. Proposed Solution

Homease is a mobile app where a customer finds a verified provider, checks the profile, fixed prices and reviews, and requests a booking for a chosen date and start time. The request goes to the provider, who can accept or reject it in the app. The customer follows the booking through a status timeline and, once the job is completed, may leave a rating and review. Trust is built through admin-verified providers, public ratings and trust indicators. Conflicting accepted bookings are prevented by a database constraint. The admin web portal lets the platform operator verify providers, manage service types, monitor bookings and reviews, and view the three charts.

The Flutter [4] mobile app and the Flutter Web admin portal both connect to Supabase [5], a backend platform built on PostgreSQL [6] that provides login, file storage and the database. Access rules and booking logic are written inside the database, so they apply no matter which client sends the request.

### Access

Public catalogue data (verified provider profiles, offerings, ratings and visible reviews) can be read without seeing private fields. Each user can read and change their own private profile data. A provider can read bookings assigned to them, subject to the Pending visibility rule below. The admin can read users, providers, bookings, reviews and verification files. A customer cannot accept a booking. A provider cannot edit another provider’s offering. Role is stored in the database and cannot be changed by the client.

### Booking lifecycle

| Status | Who can set it | From | Notes |
| --- | --- | --- | --- |
| Pending | Customer | (new request) | Does not occupy the calendar. Several Pending requests may overlap. |
| Accepted | Provider | Pending | Occupies the calendar. Full address and phone become visible to that provider. |
| Rejected | Provider | Pending | Terminal. The customer may send a new request later. |
| Completed | Provider | Accepted, after the start time | Terminal for status. The customer may then review. |
| Cancelled | Customer or provider | Pending or Accepted | Requires a reason. Terminal. A provider no-show mark also sets Cancelled. |

The admin monitors bookings and records issue notes. The admin does not change booking status. After Completed, the status stays Completed even if an issue is reported. The agreed price stays the fixed price copied at request time; the app does not change the price on site. The provider may mark Completed only after the start time. A provider who cancels an Accepted booking does not receive a strike. A suspended customer may still cancel their own Pending or Accepted booking.

### Pending visibility and column privacy

While a booking is Pending, the assigned provider may see the customer’s full name, the service, date, time, area and notes. The full street address and the customer’s phone number are shown to that provider only after Accept.

Row Level Security hides or shows whole rows. It cannot hide selected columns of a row the provider is otherwise allowed to read. Homease therefore uses a redacted booking read: while the booking is Pending, the provider’s read omits full address and phone; after Accept, the same provider’s read includes them. The customer and the admin can read the full booking they are allowed to see.

### Price, area and overlap

Every offering has one fixed price in whole PKR, greater than zero. Duration is from 30 minutes to 8 hours, in 30-minute steps. A provider may have several offerings, including more than one of the same service type. The provider may edit or hide an offering. Existing bookings keep the price and duration copied at request time. When the customer books, that price is copied onto the booking as the agreed price. There is no starting price and no quotation step.

Area is this fixed list. The same list is used when a provider sets coverage and when a customer searches. Free-text area names are not used.

- Islamabad: F-6, F-7, F-8, F-10, F-11, G-9, G-10, G-11, I-8, Blue Area
- Rawalpindi: Saddar, Satellite Town, Bahria Town, DHA, Chaklala, Westridge

Only Accepted bookings occupy the calendar. A Pending request may overlap an Accepted booking or another Pending request. When the provider accepts, the database rejects the accept if the new range would overlap another Accepted booking of the same provider. If one booking ends at 11:00 and the next starts at 11:00, that is allowed. Duration is copied from the offering onto the booking at request time and is not edited later. Overlap uses that copied duration, not the actual finish time. Times are stored and shown in Asia/Karachi. There is no travel buffer and no working-hours check.

### Identity document

The provider uploads one CNIC front image after seeing a consent notice. The file is JPEG or PNG and at most 5 MB. The same limit applies to the profile photo. The file sits in a private bucket, is never public, and can be opened only by the admin. When the admin approves or rejects, the decision is saved and the image is deleted by a server-side step, so closing the admin page does not leave the file in storage. If deletion fails, the file stays private and deletion is retried. If the image is unreadable, the admin rejects it. After a reject, the provider may upload a new image and apply again.

### Reviews, strikes and notifications

One review is allowed per Completed booking. The rating is 1 to 5. The comment is optional. The admin can hide or unhide a review. Hidden reviews do not appear publicly and do not count in the average.

A no-show is not a separate status. It is a Cancelled booking with reason “no-show” and one strike on the customer. The provider may mark no-show after the start time, while the booking is still Accepted. Three strikes allow admin suspension. Suspension is an admin action, not an automatic lock. A suspended customer can still log in, view history, cancel an existing booking and leave a review on a Completed booking, and cannot create a new booking. The admin can unsuspend. The customer and the admin can see the strike count. The public cannot.

Booking address and phone stay with the booking history. Notifications are an in-app list only. The events and recipients are the short list in Section 4.

### Permission outline

| Action | Public | Customer | Provider | Admin |
| --- | --- | --- | --- | --- |
| Read verified catalogue, ratings, visible reviews | Allow | Allow | Allow | Allow |
| Register as customer or provider | Allow | Deny | Deny | Deny |
| Log in | Allow | Allow | Allow | Allow |
| Reset own password | Deny | Allow | Allow | Deny |
| Read own private profile | Deny | Allow | Allow | Allow |
| Change own private profile | Deny | Allow | Allow | Allow |
| Read another user’s private profile | Deny | Deny | Deny | Allow |
| Create, edit or hide own offering | Deny | Deny | Allow | Deny |
| Edit another provider’s offering | Deny | Deny | Deny | Deny |
| Upload own identity image | Deny | Deny | Allow | Deny |
| Re-apply after reject | Deny | Deny | Allow | Deny |
| Create a booking | Deny | Allow, if not suspended | Deny | Deny |
| Read assigned booking while Pending (redacted) | Deny | Own booking | Allow | Allow |
| Read full address and phone on a booking | Deny | Own booking | After Accept | Allow |
| Accept or reject a Pending booking | Deny | Deny | Assigned only | Deny |
| Mark Completed after start time | Deny | Deny | Assigned Accepted | Deny |
| Cancel Pending or Accepted | Deny | Own booking | Assigned booking | Deny |
| Mark no-show after start time | Deny | Deny | Assigned Accepted | Deny |
| Report an issue | Deny | Own eligible booking | Assigned eligible booking | Deny |
| Read an issue report | Deny | Own report | Own report | Allow |
| Submit a review | Deny | Own Completed booking | Deny | Deny |
| Read own notifications | Deny | Allow | Allow | Allow |
| Open identity image | Deny | Deny | Deny | Allow |
| Approve or reject verification | Deny | Deny | Deny | Allow |
| Add, rename or disable a service type | Deny | Deny | Deny | Allow |
| Hide or unhide a review | Deny | Deny | Deny | Allow |
| Suspend after three no-show strikes | Deny | Deny | Deny | Allow |
| Unsuspend a customer | Deny | Deny | Deny | Allow |
| View the three charts | Deny | Deny | Deny | Allow |

The permission test runs this outline, including calls made with another user’s login, not only hidden buttons in the app.

## 6. Existing Systems / Literature Review

| System | Strengths | Weaknesses |
| --- | --- | --- |
| Mahir Company (formerly Mr. Mahir) [9], [10] | Operating since 2019 in Lahore, Karachi, Islamabad, Rawalpindi and Multan; reports 100,000+ active users and 160+ home maintenance services; separate customer and technician apps; advertises verified technicians, doorstep service, fair charges and a 60-minute arrival time | Company-managed model: customers book a service rather than browsing and comparing individual provider profiles and reviews (based on its public website); some services are available only in Lahore |
| Urban Company [7] | Large network (50,000+ trained professionals, 12 million+ customers, 60 cities in 4 countries); a technology platform covering a variety of services at home | No reported presence in Pakistan (its markets include India, the UAE and Singapore); services are built around its own trained professional network |
| TaskRabbit [8] | Customers compare Taskers by hourly rate, skills and reviews, pick a time slot, then chat and book in the app | Operates in eight countries in North America and Europe, not Pakistan; hourly rates and in-app payment rather than cash on service |
| Social media groups and classified ads (Facebook groups, OLX, WhatsApp) | Free, familiar, wide reach | No verification, no booking record, no status tracking, no structured reviews, difficult price comparison |
| Word of mouth and phone directories | Trusted when a personal reference exists | Limited to personal circles, no availability information, no transparency or accountability |
| Homease (proposed) | Comparison of independent verified providers, area-based search on a fixed list, fixed prices, duration-based booking with conflict prevention, status timeline, structured reviews, admin moderation | Limited to selected service types and areas in the initial version; no online payments |

## 7. Methodology

The project will follow an iterative and incremental development model. Requirements and design are finalized first, then the system is built in increments and tested as it is built, with a final testing phase for integration, permission checks and bug fixing [1].

This model suits a two-person team because it produces a working system early, allows supervisor feedback between increments, and lowers the risk of discovering major problems only at the end. The work is split so that each member owns complete vertical slices, from database to interface, and reviews the other’s code.

**Evaluation plan.** In addition to the functional test cases, the system will be evaluated with three measurable tests:

- **Concurrency test:** one provider and at least 100 overlapping Pending bookings for the same time range. A script sends at least 100 simultaneous accept requests, repeated several times. The expected result is exactly one Accepted booking in every run. The other requests stay Pending, and the provider may reject them afterwards.
- **Permission test:** the permission outline in Section 5, recording whether each unauthorized request was rejected. The expected result is that all of them are rejected.
- **Usability test:** at least 8 participants, including at least 2 real service providers, complete the main tasks: search by service type and area, send a booking, accept or reject, follow status, and leave a review. We record the task completion rate, time per task and a System Usability Scale score [11], with a target of 68 or higher, the commonly used average.

The 30 documented test cases cover the five booking statuses, the Pending visibility rule, overlap (including touching end and next start), fixed-price copy, area search, verification and re-apply, review hiding, no-show appeal, suspension, and the permission outline.

## 8. Tools and Technologies

| Layer | Technology |
| --- | --- |
| Mobile app (customers and providers) | Flutter and Dart, supabase_flutter, Riverpod (state management) |
| Admin web portal | Flutter Web, fl_chart (charts) |
| Backend | Supabase: PostgreSQL database, Auth (email and password, JWT), Storage, Row Level Security, SQL functions |
| Other tools | Draw.io, Git and GitHub, Android Studio, Visual Studio Code |

The interface language is English. The mobile app targets Android 8.0 or later.

## 9. Expected Deliverables

- Software Requirements Specification (SRS), including use cases and functional and non-functional requirements
- Software Design Document (SDD), including system architecture, ERD, database schema, access policy design, the redacted booking read, and the booking state diagram
- Working system: Flutter mobile app (customer and provider) and admin web portal, loaded with demonstration data
- Test plan and test report, including the concurrency, permission and usability evaluation results
- User manual and final report

## 10. Timeline

| Phase | Activity | Duration |
| --- | --- | --- |
| 1 | Requirement gathering: finalize scope, user roles, use cases and requirements | 2 weeks |
| 2 | Design: architecture, ERD, access policy plan, booking state diagram, UI wireframes | 3 weeks |
| 3 | Implementation: database schema and policies, authentication, verification, booking functions, Flutter app, admin portal, notifications and seed data | 6 weeks |
| 4 | Testing and evaluation: functional testing, concurrency and permission tests, usability test with real users and providers, bug fixing | 2 weeks |
| 5 | Documentation and submission: final report, user manual, slides and demo preparation | 1 week |

Build order inside Phase 3: (1) database schema, email/password login and access rules; (2) provider profiles and a minimal admin verification path (upload, approve, reject, delete image); (3) public search by service type and area; (4) booking flow, redacted Pending read, overlap rule and status timeline; (5) reviews and the rest of the admin portal, including charts; (6) notifications and seed data. Public search is built only after an admin can verify a provider, so listings follow the verification rule. The feature set is frozen at the end of Phase 3, so Phase 4 is used only for testing and fixing. Usability test participants, including at least 2 service providers, are recruited during Phase 3. Optional features are not started unless the core path in this build order already works.

## 11. Risks and Mitigation

| Risk | Likelihood | Impact | Mitigation |
| --- | --- | --- | --- |
| Learning Row Level Security and SQL functions takes longer than planned | Medium | High | Build and test access policies and the booking function first; keep a small set of policies that both members review |
| Concurrent requests create overlapping bookings | Low | High | Database exclusion constraint on Accepted bookings instead of application checks, verified by the concurrency test |
| Identity images are exposed or kept too long | Low | High | Private storage readable only by the admin, consent at upload, server-side deletion when the admin decides |
| Full address or phone is visible too early | Medium | High | Redacted booking read while Pending; RLS alone is not used to hide those columns |
| Cash payments lead to no-shows and disputes | Medium | Medium | Agreed price saved with each booking, issue reports resolved by the admin with a note, no-show strikes and suspension |
| Scope grows beyond what two members can finish | Medium | High | Optional features only after the core is stable; feature freeze at the end of Phase 3 |
| One member becomes unavailable | Low | High | Vertical slices, mutual code review and shared documentation so both members can explain every part |
| Free hosting limits or an outage before the demo | Medium | Medium | Keep the schema as SQL files in Git, wake the project before the demo and keep a recorded backup demo |
| Too few real providers join the usability test | Medium | Medium | Recruit during Phase 3; accept 2 to 3 providers plus other participants as customers |
| Fake providers or fake reviews | Medium | Medium | Admin verification before listing, reviews only for completed bookings, admin can hide a review |

## 12. References

1. I. Sommerville, *Software Engineering*, 10th ed. Boston, MA, USA: Pearson, 2016.
2. M. Jones, J. Bradley, and N. Sakimura, “JSON Web Token (JWT),” Internet Engineering Task Force, RFC 7519, May 2015. [Online]. Available: https://www.rfc-editor.org/info/rfc7519
3. OWASP Foundation, “A01:2025 Broken Access Control,” OWASP Top 10:2025. [Online]. Available: https://owasp.org/Top10/2025/A01_2025-Broken_Access_Control/ (accessed Dec. 4, 2026).
4. Google, “Flutter documentation.” [Online]. Available: https://docs.flutter.dev (accessed Dec. 4, 2026).
5. Supabase, “Row Level Security,” Supabase Docs. [Online]. Available: https://supabase.com/docs/guides/database/postgres/row-level-security (accessed Dec. 4, 2026).
6. The PostgreSQL Global Development Group, “PostgreSQL 18 Documentation.” [Online]. Available: https://www.postgresql.org/docs/18/ (accessed Dec. 4, 2026).
7. Urban Company, “About Us.” [Online]. Available: https://urbancompany.com/about (accessed Dec. 4, 2026).
8. Taskrabbit, “How Taskrabbit works.” [Online]. Available: https://www.taskrabbit.com/how-it-works (accessed Dec. 4, 2026).
9. Mahir Company, “Mahir Company App: Home maintenance services.” [Online]. Available: https://mahircompany.com/ (accessed Dec. 4, 2026).
10. Mahir Company, “FAQs.” [Online]. Available: https://mahircompany.com/faqs (accessed Dec. 4, 2026).
11. J. Brooke, “SUS: A quick and dirty usability scale,” in *Usability Evaluation in Industry*, P. W. Jordan, B. Thomas, B. A. Weerdmeester, and I. L. McClelland, Eds. London, U.K.: Taylor & Francis, 1996, pp. 189–194.
