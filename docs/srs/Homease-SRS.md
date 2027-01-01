# Software Requirements Specification (SRS)

**Project:** Homease – Design and Development of a Home Services Booking and Management System with a Mobile App and an Admin Web Portal

**Course:** CSSE4183 – Final Year Project

**Version:** 1.4

**Prepared by:** Saif Haider Khan / R1F23UBSCS066, Talha Rehan / R1F23UBSCS116

**Supervisor:** Prof. Hamza Niaz

**Date:** 01/01/2027

**Status:** SRS draft for review. Requirements are taken from the finalized first-version proposal. Context and use-case diagrams are included. Screen designs are included in Section 5.1. Requirements remain those of version 1.2.

Based on IEEE 830 and the course SRS template.

## Version history

| Version | Date | Author | Description |
| --- | --- | --- | --- |
| 1.0 | 01/01/2027 | Saif Haider Khan, Talha Rehan | Initial complete SRS from the finalized proposal |
| 1.1 | 01/01/2027 | Saif Haider Khan, Talha Rehan | Added the context diagram and use-case diagrams required by the SRS template |
| 1.2 | 01/01/2027 | Saif Haider Khan, Talha Rehan | Corrected review defects: diagram labels, UC-02 actors, FR-27 cross-reference, hidden-offering rule, Cancelled wording, version number, and the Section 3 format claim |
| 1.3 | 01/01/2027 | Saif Haider Khan, Talha Rehan | Added the screen designs required in Section 5.1. Functional requirements are unchanged from version 1.2. |
| 1.4 | 01/01/2027 | Saif Haider Khan, Talha Rehan | Redesigned Section 5.1 screen mockups. Functional requirements are unchanged from version 1.2. |

---

## 1. Introduction

### 1.1 Purpose

This SRS states what the first version of Homease shall do. It is the requirements baseline for design, implementation, and testing. The intended readers are the supervisor, the two developers, and anyone who later tests or evaluates the system.

This document specifies required behaviour. It does not specify architecture, database schema, or screen layouts. Those belong in the Software Design Document.

### 1.2 Document conventions

- Functional requirements use IDs `FR-01`, `FR-02`, and so on.
- Non-functional requirements use IDs `NFR-01`, `NFR-02`, and so on.
- Use cases use IDs `UC-01`, `UC-02`, and so on.
- Priority is High, Medium, or Low. High means the first version is incomplete without it.
- “Shall” means a required behaviour.
- Times are Asia/Karachi unless a sentence says otherwise.

### 1.3 Intended audience

| Reader | Use of this SRS |
| --- | --- |
| Supervisor | Review scope, rules, and acceptance criteria |
| Developers | Implement only the frozen first version |
| Testers | Derive the 30 test cases, permission test, and concurrency test |
| Future readers | See what version 1 includes and excludes |

### 1.4 Product scope

Homease is a comparison marketplace for independent household-service providers in Islamabad and Rawalpindi. Customers and providers use a Flutter Android app. The administrator uses a Flutter Web portal. The backend is Supabase.

A customer can browse verified providers, compare fixed prices and ratings, and request a booking. A provider can manage a profile and offerings, and accept or reject requests. The admin verifies providers, manages service types, monitors bookings and reviews, and records issue notes.

Payment is cash on service. The first version does not take online payment.

### 1.5 Definitions, acronyms and abbreviations

| Term | Definition |
| --- | --- |
| SRS | Software Requirements Specification |
| SDD | Software Design Document |
| RLS | Row Level Security |
| CNIC | Computerized National Identity Card |
| PKR | Pakistani Rupee |
| SUS | System Usability Scale |
| Public catalogue | Verified provider profiles, visible offerings, ratings, and visible reviews |
| Offering | One priced service a provider offers, with a fixed price and duration |
| Agreed price | The offering’s fixed price, copied onto the booking at request time |
| Area | One value from the fixed Islamabad and Rawalpindi list |
| Pending visibility | While a booking is Pending, the provider sees name, service, date, time, area, and notes, and does not see full address or phone |
| Redacted booking read | The provider’s Pending read that omits full address and phone |
| Strike | One no-show mark recorded against a customer |
| Verified | An admin has approved the provider after seeing one CNIC front image. It is not a skill test or trade licence |
| Hidden review | A review the admin has hidden. It is not public and does not count in the average |

### 1.6 References

1. Homease final project proposal, `docs/proposal/Homease-Project-Proposal-Final.md`, 01/01/2027.
2. Homease first-version scope freeze, `docs/proposal/Homease-V1-Scope-Freeze.md`, 01/01/2027.
3. IEEE Std 830-1998, IEEE Recommended Practice for Software Requirements Specifications.
4. I. Sommerville, *Software Engineering*, 10th ed. Boston, MA, USA: Pearson, 2016.
5. OWASP Foundation, “A01:2025 Broken Access Control,” OWASP Top 10:2025.
6. Supabase, “Row Level Security,” Supabase Docs.
7. J. Brooke, “SUS: A quick and dirty usability scale,” 1996.

---

## 2. Overall description

### 2.1 Product perspective

Homease is a new standalone system. It is not part of Mahir Company or any other existing marketplace.

The system boundary is:

- Flutter Android app for customers and providers
- Flutter Web admin portal
- Supabase: authentication, PostgreSQL, file storage, Row Level Security, and SQL functions

A visitor who is not logged in may read the public catalogue. Booking, provider work, and admin work require login.

The context diagram below shows Homease as one system and the four actors who interact with it. Architecture, ERD, and screen designs remain deferred to the SDD. This SRS names the required screens and the data each screen must handle. It does not design those screens.

![Homease context diagram](context-diagram.png)

### 2.2 Product functions

1. Register, log in, log out, and reset a password.
2. Manage provider profile, offerings, coverage, and CNIC upload.
3. Verify providers and delete the CNIC image after the decision.
4. Search verified providers by service type and area.
5. Create, accept, reject, complete, and cancel bookings under one lifecycle.
6. Hide full address and phone until Accept.
7. Prevent overlapping Accepted bookings for the same provider.
8. Show a booking status timeline.
9. Record reviews, issues, no-shows, strikes, and suspension.
10. Show an in-app notification list.
11. Provide the admin portal and three charts.
12. Load seed data for demonstration.

### 2.3 User classes and characteristics

| User class | Description | Technical skill |
| --- | --- | --- |
| Public visitor | Reads the public catalogue without logging in | Can use a mobile app |
| Customer | Searches, books, tracks status, reports issues, and reviews | Can use a mobile app |
| Provider | Manages profile and offerings, answers requests, completes jobs | Can use a mobile app |
| Administrator | Verifies providers, manages types, monitors the platform | Can use a desktop browser |

One account has one role. The public apps cannot create an admin. The first admin account is created once in the database before demonstration.

### 2.4 Operating environment

| Item | Requirement |
| --- | --- |
| Customer and provider client | Flutter Android app, Android 8.0 or later |
| Admin client | Flutter Web in a desktop browser |
| Backend | Supabase: PostgreSQL, Auth with email and password, Storage, RLS, SQL functions |
| Time zone | Asia/Karachi |
| Language | English |
| Region | Islamabad and Rawalpindi, using the fixed area list |

### 2.5 Design and implementation constraints

- Access rules and booking logic shall be enforced in the database, so they apply no matter which client sends the request.
- Role shall be stored in the database and shall not be changeable by the client.
- RLS hides or shows whole rows. It shall not be used alone to hide address and phone on a Pending booking.
- Identity images shall be JPEG or PNG and at most 5 MB. Profile photos have the same limit.
- The first version shall not add features listed as optional or out of scope.
- Demo data shall never use a real CNIC image.

### 2.6 Assumptions and dependencies

- Customers and providers have an Android 8.0 or later phone and internet access.
- The admin uses a desktop browser.
- Supabase Auth, Storage, and PostgreSQL remain available for development and demonstration.
- Payment happens in cash between customer and provider, outside the app.
- Usability testing can recruit at least 8 participants, including at least 2 real service providers.

---

## 3. System features (functional requirements)

Each feature lists its requirements in a table. The blocks under a table give actor, trigger, main flow, result, and acceptance criteria where a flow is needed. A table row is the requirement when no block follows.

### 3.1 Accounts and access

Description and priority: Registration, login, logout, password reset, and role checks. Priority: High.

| ID | Requirement |
| --- | --- |
| FR-01 | The system shall allow a visitor to register as a customer or a provider with full name, email, password, and phone number. |
| FR-02 | The system shall allow a registered user to log in and log out with email and password. |
| FR-03 | The system shall allow a customer or provider to reset a password by email. |
| FR-04 | The system shall not require email confirmation in the first version. |
| FR-05 | The system shall give each account exactly one role: customer, provider, or admin. |
| FR-06 | The system shall not allow the public apps to create an admin account. |
| FR-07 | The system shall enforce the permission matrix in Section 3.14 in the database. |

**FR-01 Register**

- Actor: Public visitor
- Trigger: The visitor submits the registration form
- Main flow: The visitor chooses customer or provider, enters full name, email, password, and phone, and submits. The system creates the account with that one role.
- Result: The new user can log in.
- Acceptance: A customer account and a provider account can be created with those four fields. A second role cannot be added to the same account. The form cannot create an admin.

**FR-02 Log in and log out**

- Actor: Customer, provider, or admin
- Trigger: The user submits email and password, or chooses logout
- Main flow: The system checks the credentials and opens the role’s home. Logout ends the session.
- Result: The user is signed in or signed out.
- Acceptance: Valid credentials succeed. Invalid credentials fail. After logout, private data is not shown.

**FR-03 Password reset**

- Actor: Customer or provider
- Trigger: The user requests a password reset
- Main flow: The system sends a reset email. The user sets a new password.
- Result: The user can log in with the new password.
- Acceptance: Reset works for customer and provider. Admin password reset is not offered in the public apps.

### 3.2 Service types and areas

Description and priority: Admin-managed service types and the fixed area list. Priority: High.

| ID | Requirement |
| --- | --- |
| FR-08 | The system shall provide the service types plumbing, electrical, AC, and cleaning. |
| FR-09 | The system shall let the admin add, rename, or disable a service type, and shall not delete a type in the first version. |
| FR-10 | The system shall use one fixed area list for provider coverage and customer search. |

**FR-08 Initial service types**

- Actor: Admin, customer, provider
- Trigger: Search, offering creation, or admin type management
- Main flow: The four initial types are available. Each type belongs to one group: home maintenance and repair, or cleaning. Customers search by service type, not by group.
- Result: A customer can search plumbing, electrical, AC, or cleaning.
- Acceptance: All four types appear in search. Groups are admin labels only.

**FR-09 Manage service types**

- Actor: Admin
- Trigger: The admin adds, renames, or disables a type
- Main flow: Add creates a type. Rename changes its name. Disable removes it from search and from new offerings. Existing offerings and bookings keep the type.
- Result: The catalogue uses the updated type list.
- Acceptance: A disabled type cannot be used for a new offering. No delete action exists.

**FR-10 Fixed area list**

- Actor: Customer, provider
- Trigger: Coverage selection or search
- Main flow: The user picks an area from the fixed list. Free-text area names are rejected.
- Result: Search and coverage use the same values.
- Acceptance: The list is exactly: Islamabad — F-6, F-7, F-8, F-10, F-11, G-9, G-10, G-11, I-8, Blue Area; Rawalpindi — Saddar, Satellite Town, Bahria Town, DHA, Chaklala, Westridge.

### 3.3 Provider profile, offerings, and verification

Description and priority: Provider setup and admin verification. Priority: High.

| ID | Requirement |
| --- | --- |
| FR-11 | The system shall let a provider edit photo, description, experience, offerings, and coverage. |
| FR-12 | The system shall require each offering to have one fixed price in whole PKR greater than zero, and a duration from 30 minutes to 8 hours in 30-minute steps. |
| FR-13 | The system shall let a provider hide or edit an offering. A hidden offering shall not appear in public search or on the public profile, and shall not be chosen for a new booking. Existing bookings shall keep the price and duration already copied onto them. |
| FR-14 | The system shall let an unverified provider log in and prepare a profile, and shall keep that provider out of public search until approval. |
| FR-15 | The system shall accept one CNIC front image after a consent notice, store it privately, and let only the admin open it. |
| FR-16 | The system shall let the admin approve or reject verification, then delete the image by a server-side step, and keep only verified status, date, and admin ID. |
| FR-17 | The system shall let a rejected provider upload a new image and apply again. An unreadable image shall be rejected. |

**FR-11 Provider profile**

- Actor: Provider
- Trigger: The provider saves profile or coverage
- Main flow: The provider edits photo, description, experience, and areas from the fixed list.
- Result: The profile is saved. Public search still hides the provider until verified.
- Acceptance: Coverage accepts only fixed-list areas. Photo is JPEG or PNG and at most 5 MB.

**FR-12 Offerings**

- Actor: Provider
- Trigger: The provider creates an offering
- Main flow: The provider chooses a service type, fixed price, and duration.
- Result: The offering is stored.
- Acceptance: Price is whole PKR and greater than zero. Duration is 30 minutes to 8 hours in 30-minute steps. A provider may have more than one offering of the same type.

**FR-14 Unverified provider**

- Actor: Provider, public visitor
- Trigger: Search, or unverified provider login
- Main flow: The unverified provider can log in, edit the profile, add offerings, and upload the CNIC image. Public search does not list the provider.
- Result: The provider is hidden from the public catalogue until approval.
- Acceptance: A visitor cannot open an unverified provider as a public listing.

**FR-15 and FR-16 Verification**

- Actor: Provider, admin
- Trigger: The provider uploads a CNIC front image; the admin approves or rejects
- Main flow: The provider sees a consent notice and uploads one JPEG or PNG image of at most 5 MB. The file stays private. The admin opens it, records approve or reject, and the image is deleted by a server-side step. If deletion fails, the file stays private and deletion is retried.
- Result: An approved provider can appear in public search. A rejected provider cannot.
- Acceptance: Only the admin can open the image. After the decision, the image is gone or deletion is retried. Only status, date, and admin ID remain. Closing the admin page does not leave the file in storage.

### 3.4 Search and provider profiles

Description and priority: Public discovery of verified providers. Priority: High.

| ID | Requirement |
| --- | --- |
| FR-18 | The system shall let anyone search verified providers by service type and area. |
| FR-19 | The system shall sort results by the lowest visible matching offering price for the searched type, or by average rating. |
| FR-20 | The system shall show a provider profile with visible offerings, fixed prices, ratings, visible reviews, verified badge, average rating, and completed jobs. |

**FR-18 Search**

- Actor: Public visitor, customer, provider, admin
- Trigger: The user chooses a service type and an area
- Main flow: The system lists verified providers who have a visible offering of that type and cover that area.
- Result: Matching verified providers are shown.
- Acceptance: Unverified providers do not appear. A provider whose only matching offering is hidden does not appear for that type. Area and type must come from the allowed lists.

**FR-19 Sort**

- Actor: Same as search
- Trigger: The user chooses sort by price or rating
- Main flow: Price sort uses the lowest visible matching offering price. Rating sort uses the average of visible reviews. A provider with no visible reviews shows “No ratings yet” and sorts as rating 0.
- Result: The list is ordered.
- Acceptance: Hidden reviews do not affect the average or the sort.

**FR-20 Profile**

- Actor: Same as search
- Trigger: The user opens a verified provider
- Main flow: The system shows visible offerings, fixed prices, visible reviews, verified badge, average rating, and completed-job count. Completed jobs means the number of bookings with status Completed.
- Result: The user can compare providers.
- Acceptance: Hidden offerings are not shown. Hidden reviews are not shown. Private customer data is not shown.

### 3.5 Booking request

Description and priority: Customer booking request. Priority: High.

| ID | Requirement |
| --- | --- |
| FR-21 | The system shall let a logged-in customer who is not suspended create a booking by choosing offering, date, start time, area, full address, and notes. |
| FR-22 | The system shall require the start time to be in the future, on a 30-minute mark, and no more than 14 days ahead. |
| FR-23 | The system shall require the booking area to be one the provider covers. |
| FR-24 | The system shall copy the offering’s fixed price and duration onto the booking and shall not change them later. |
| FR-25 | The system shall create the booking as Pending and shall keep booking history. |

**FR-21 Create booking**

- Actor: Customer
- Trigger: The customer submits a booking request
- Main flow: The customer chooses a verified provider’s visible offering, date, start time, covered area, full address, and notes. The form tells the customer not to put street address or phone in the notes. The system saves the request as Pending.
- Result: The provider receives a Pending request. The customer can see the booking.
- Acceptance: A suspended customer cannot create a booking. A provider cannot create a booking. Address and phone are stored on the booking.

**FR-22 Time rules**

- Actor: Customer
- Trigger: The customer chooses a start time
- Main flow: The system accepts only a future start on a 30-minute mark, at most 14 days ahead.
- Result: Invalid times are rejected.
- Acceptance: A past time, a time not on a 30-minute mark, or a time more than 14 days ahead is rejected.

**FR-24 Price and duration copy**

- Actor: System, on booking create
- Trigger: A valid booking request is saved
- Main flow: The system copies the offering’s current fixed price and duration onto the booking.
- Result: Later offering edits do not change that booking’s price or duration.
- Acceptance: The saved agreed price equals the offering price at request time. There is no quotation step.

### 3.6 Booking lifecycle, privacy, and overlap

Description and priority: Status changes, Pending privacy, timeline, and overlap prevention. Priority: High.

| ID | Requirement |
| --- | --- |
| FR-26 | The system shall use only the five statuses Pending, Accepted, Rejected, Completed, and Cancelled. |
| FR-27 | The system shall allow only the transitions in the booking status table in Section 3.6. |
| FR-28 | The system shall show the assigned provider, while Pending, only the customer’s full name, service, date, time, area, and notes. |
| FR-29 | The system shall show full address and phone to that provider only after Accept. |
| FR-30 | The system shall let the assigned provider accept or reject a Pending booking. |
| FR-31 | The system shall reject an accept if the new Accepted range would overlap another Accepted booking of the same provider. |
| FR-32 | The system shall allow two Accepted bookings of the same provider to touch, and shall not treat touching as overlap. |
| FR-33 | The system shall let the assigned provider mark an Accepted booking Completed only after the start time. |
| FR-34 | The system shall let the customer or the assigned provider cancel a Pending or Accepted booking with a free-text reason. |
| FR-35 | The system shall keep a timestamped timeline of every status change. |
| FR-36 | The system shall not let the admin change booking status. |

**Booking status table**

| Status | Who can set it | From | Rule |
| --- | --- | --- | --- |
| Pending | Customer | New request | Does not occupy the calendar. Several Pending requests may overlap. |
| Accepted | Provider | Pending | Occupies the calendar. Full address and phone become visible to that provider. |
| Rejected | Provider | Pending | Terminal. The customer may send a new request later. |
| Completed | Provider | Accepted, after the start time | Terminal for status. The customer may then review. |
| Cancelled | Customer or provider | Pending or Accepted | Requires a reason. Terminal. A provider mark of a customer no-show also sets Cancelled. |

**FR-28 and FR-29 Pending privacy**

- Actor: Provider, customer, admin
- Trigger: A party opens a booking
- Main flow: While Pending, the assigned provider’s read omits full address and phone. After Accept, that provider’s read includes them. The customer and the admin can read the full booking they are allowed to see.
- Result: Address and phone stay hidden until Accept.
- Acceptance: A Pending read by the assigned provider does not contain full address or phone. After Accept, the same provider can read them. Another provider cannot read the booking.

**FR-31 and FR-32 Overlap**

- Actor: Provider, system
- Trigger: The provider accepts a Pending booking
- Main flow: Only Accepted bookings occupy the calendar. End time is start time plus the duration copied onto the booking. The database rejects the accept if the range overlaps another Accepted booking of the same provider. If one booking ends at 11:00 and the next starts at 11:00, the accept is allowed. Pending bookings may overlap Accepted bookings or other Pending bookings. Overlap uses the copied duration, not the actual finish time. There is no travel buffer and no working-hours check.
- Result: At most one Accepted booking occupies any instant of a provider’s calendar.
- Acceptance: An overlapping accept fails. A touching accept succeeds. A Pending request may be created even if it overlaps an Accepted booking.

**FR-33 Complete**

- Actor: Provider
- Trigger: The provider marks the job complete
- Main flow: The booking must be Accepted and assigned to that provider, and the start time must have passed.
- Result: Status becomes Completed. The customer may then review.
- Acceptance: Complete before the start time is rejected. Complete by the customer or admin is rejected.

**FR-34 Cancel**

- Actor: Customer or assigned provider
- Trigger: The actor cancels and enters a reason
- Main flow: The booking must be Pending or Accepted. The reason is required free text. Ordinary cancel cannot set the reason “no-show”. A provider cancel of an Accepted booking does not add a strike. A suspended customer may still cancel their own Pending or Accepted booking.
- Result: Status becomes Cancelled.
- Acceptance: Cancel without a reason fails. Cancel of Completed, Rejected, or Cancelled fails.

### 3.7 Reviews

Description and priority: Ratings after completed jobs. Priority: High.

| ID | Requirement |
| --- | --- |
| FR-37 | The system shall allow one review per Completed booking, with a whole-number rating from 1 to 5 and an optional comment. |
| FR-38 | The system shall allow a review after an issue is reported on a Completed booking. |
| FR-39 | The system shall not allow the customer to edit a review after submit. |
| FR-40 | The system shall calculate the provider’s average rating from visible reviews only. |
| FR-41 | The system shall let the admin hide or unhide a review. |

**FR-37 Submit review**

- Actor: Customer
- Trigger: The customer submits a review on their Completed booking
- Main flow: The customer enters a rating from 1 to 5 and may enter a comment. The system stores one review for that booking.
- Result: The review appears on the public profile unless later hidden. The average updates.
- Acceptance: A second review on the same booking is rejected. A review on a booking that is not Completed is rejected. Rating outside 1 to 5 is rejected.

### 3.8 Issues, no-shows, strikes, and suspension

Description and priority: Cash-service dispute records. Priority: High.

| ID | Requirement |
| --- | --- |
| FR-42 | The system shall let a customer or provider report an issue on an Accepted or Completed booking, and shall let the customer report an issue on a Cancelled booking whose reason is “no-show”. |
| FR-43 | The system shall store each issue as one required text field, allow more than one report on a booking, and let only the reporter and the admin read a report. |
| FR-44 | The system shall let the admin record a resolution note, notify the reporter, and leave the booking status unchanged. |
| FR-45 | The system shall let the assigned provider mark a customer no-show after the start time, while the booking is still Accepted. |
| FR-46 | The system shall set a no-show booking to Cancelled with reason “no-show” and add one strike to the customer. |
| FR-47 | The system shall allow the admin to suspend a customer after three strikes, and shall not suspend automatically. |
| FR-48 | The system shall let the admin unsuspend a customer. |
| FR-49 | The system shall let a suspended customer log in, view history, cancel an existing booking, and review a Completed booking, and shall not let that customer create a new booking. |
| FR-50 | The system shall show the strike count to the customer and the admin, and shall not show it publicly. |

**FR-45 and FR-46 No-show**

- Actor: Provider
- Trigger: The provider marks no-show
- Main flow: The booking is Accepted and assigned to that provider, and the start time has passed. The system sets Cancelled with reason “no-show” and adds one strike. Only this action may set reason “no-show”.
- Result: The booking is Cancelled. The customer has one more strike.
- Acceptance: No-show before the start time is rejected. No-show on a booking that is not Accepted is rejected. The customer may then report the no-show as an issue.

**FR-47 Suspension**

- Actor: Admin
- Trigger: The admin suspends a customer who has three strikes
- Main flow: The admin chooses suspend. The system blocks new bookings and notifies the customer.
- Result: The customer is suspended.
- Acceptance: Suspension before three strikes is rejected. Three strikes alone do not suspend the customer.

### 3.9 Notifications

Description and priority: In-app notification list. Priority: Medium.

| ID | Requirement |
| --- | --- |
| FR-51 | The system shall keep an in-app notification list and shall not send push or email notifications. |
| FR-52 | The system shall create a notification for each event in the notification table. |

| Event | Recipient |
| --- | --- |
| New Pending request | Provider |
| Accept, Reject, Complete, or Cancel | The other party |
| Verification approve or reject | Provider |
| Issue resolved | The person who reported it |
| Account suspended | The customer |

**FR-51 In-app list**

- Actor: Customer, provider
- Trigger: The user opens the notification list
- Main flow: The system shows that user’s notifications.
- Result: The user can see the listed events after opening the app.
- Acceptance: No push or email is sent. A provider may miss a request until the app is opened. A user cannot read another user’s notifications.

### 3.10 Admin portal

Description and priority: Admin monitoring and control. Priority: High.

| ID | Requirement |
| --- | --- |
| FR-53 | The system shall let the admin view users. |
| FR-54 | The system shall let the admin monitor bookings and shall not let the admin change booking status. |
| FR-55 | The system shall show three charts: bookings by status, providers by verification state, and reviews currently hidden. |
| FR-56 | The system shall provide the admin actions named in the permission matrix. |

**FR-53 to FR-56 Admin portal**

- Actor: Admin
- Trigger: The admin opens the portal
- Main flow: The admin can view users, verify providers, manage service types, monitor bookings, hide or unhide reviews, suspend or unsuspend a customer, record issue notes, and view the three charts.
- Result: The admin can operate the platform without changing booking status.
- Acceptance: A customer or provider cannot open admin actions. The three charts show the named counts.

### 3.11 Seed data

| ID | Requirement |
| --- | --- |
| FR-57 | The system shall include demonstration data with unverified and verified providers, an overlap rejection, a hidden review, a reported issue, and a no-show strike, and shall not use a real CNIC image. |

### 3.12 Booking status table

The frozen lifecycle is the table in Section 3.6. No other booking status is used in the first version.

### 3.13 Area list

Islamabad: F-6, F-7, F-8, F-10, F-11, G-9, G-10, G-11, I-8, Blue Area.

Rawalpindi: Saddar, Satellite Town, Bahria Town, DHA, Chaklala, Westridge.

### 3.14 Permission matrix

The permission test shall run this matrix, including calls made with another user’s login, not only hidden buttons in the app.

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

---

## 4. Use cases

### 4.1 Use case diagram

The diagrams below use only the frozen actors and UC-01 to UC-10. A public-visitor diagram is included because a visitor can register and search without logging in.

![Public visitor use cases](usecase-visitor.png)

![Customer use cases](usecase-customer.png)

![Provider use cases](usecase-provider.png)

![Administrator use cases](usecase-admin.png)

The use-case table lists the same main flows.

| ID | Use case | Actor |
| --- | --- | --- |
| UC-01 | Register and log in | Visitor, customer, provider, admin |
| UC-02 | Search and view a provider | Public visitor, customer, provider, admin |
| UC-03 | Manage provider profile and verification | Provider, admin |
| UC-04 | Request a booking | Customer |
| UC-05 | Accept or reject a booking | Provider |
| UC-06 | Complete or cancel a booking | Customer, provider |
| UC-07 | Review a completed booking | Customer |
| UC-08 | Report and resolve an issue | Customer, provider, admin |
| UC-09 | Mark no-show and suspend | Provider, admin |
| UC-10 | Use the admin portal | Admin |

### 4.2 Use case descriptions

**UC-01 Register and log in**

| Field | Detail |
| --- | --- |
| Use Case ID | UC-01 |
| Name | Register and log in |
| Actor | Visitor, customer, provider, admin |
| Pre-condition | The visitor has no session, or the user has an account |
| Main Flow | 1. Visitor registers as customer or provider with name, email, password, and phone. 2. User logs in with email and password. 3. System opens the role’s home. 4. User may log out. |
| Alternate Flow | Customer or provider requests a password reset by email. |
| Post-condition | The user is signed in or signed out. |
| Exceptions | Invalid credentials are rejected. Public registration cannot create an admin. The admin logs in and does not register in the app. |

**UC-02 Search and view a provider**

| Field | Detail |
| --- | --- |
| Use Case ID | UC-02 |
| Name | Search and view a provider |
| Actor | Public visitor, customer, provider, or admin |
| Pre-condition | At least one verified provider exists |
| Main Flow | 1. User chooses service type and area. 2. User sorts by price or rating. 3. System lists matching verified providers. 4. User opens a profile and sees visible offerings, prices, ratings, and visible reviews. |
| Alternate Flow | No match: the system shows an empty result. |
| Post-condition | The user has compared providers. |
| Exceptions | Unverified providers are not listed. Hidden offerings are not listed. |

**UC-03 Manage provider profile and verification**

| Field | Detail |
| --- | --- |
| Use Case ID | UC-03 |
| Name | Manage provider profile and verification |
| Actor | Provider, admin |
| Pre-condition | The provider is logged in |
| Main Flow | 1. Provider edits profile, offerings, and coverage. 2. Provider uploads one CNIC front image after consent. 3. Admin opens the private image and approves or rejects. 4. System deletes the image and stores status, date, and admin ID. |
| Alternate Flow | If rejected, the provider uploads a new image and applies again. If deletion fails, the file stays private and deletion is retried. |
| Post-condition | An approved provider can appear in public search. |
| Exceptions | Unreadable image is rejected. Non-admin cannot open the image. |

**UC-04 Request a booking**

| Field | Detail |
| --- | --- |
| Use Case ID | UC-04 |
| Name | Request a booking |
| Actor | Customer |
| Pre-condition | Customer is logged in and not suspended. Provider is verified. |
| Main Flow | 1. Customer chooses offering, date, start time, area, full address, and notes. 2. System checks time, area, and coverage. 3. System copies price and duration. 4. System saves the booking as Pending. 5. Provider is notified. |
| Alternate Flow | Invalid time or uncovered area: the request is rejected. |
| Post-condition | A Pending booking exists. Address and phone are stored but hidden from the provider. |
| Exceptions | Suspended customer cannot create a booking. |

**UC-05 Accept or reject a booking**

| Field | Detail |
| --- | --- |
| Use Case ID | UC-05 |
| Name | Accept or reject a booking |
| Actor | Provider |
| Pre-condition | A Pending booking is assigned to the provider |
| Main Flow | 1. Provider opens the redacted Pending booking. 2. Provider accepts or rejects. 3. On accept, the system checks overlap. 4. If accept succeeds, status becomes Accepted and address and phone become visible to that provider. |
| Alternate Flow | Provider rejects: status becomes Rejected. |
| Post-condition | The booking is Accepted or Rejected. The customer is notified. |
| Exceptions | Overlapping accept is rejected. Another provider cannot accept the booking. |

**UC-06 Complete or cancel a booking**

| Field | Detail |
| --- | --- |
| Use Case ID | UC-06 |
| Name | Complete or cancel a booking |
| Actor | Customer, provider |
| Pre-condition | The booking is Pending or Accepted |
| Main Flow | 1. Provider marks Completed after the start time, or 2. Customer or provider cancels with a reason. 3. System writes the timeline. 4. The other party is notified. |
| Alternate Flow | Suspended customer cancels an existing booking. |
| Post-condition | Status is Completed or Cancelled. |
| Exceptions | Complete before start time is rejected. Cancel without a reason is rejected. Admin cannot change status. |

**UC-07 Review a completed booking**

| Field | Detail |
| --- | --- |
| Use Case ID | UC-07 |
| Name | Review a completed booking |
| Actor | Customer |
| Pre-condition | The customer’s booking is Completed and has no review yet |
| Main Flow | 1. Customer enters a rating from 1 to 5 and an optional comment. 2. System stores the review and updates the average. |
| Alternate Flow | Admin later hides or unhides the review. |
| Post-condition | One review exists for the booking. |
| Exceptions | Second review is rejected. Edit after submit is rejected. |

**UC-08 Report and resolve an issue**

| Field | Detail |
| --- | --- |
| Use Case ID | UC-08 |
| Name | Report and resolve an issue |
| Actor | Customer, provider, admin |
| Pre-condition | The booking is Accepted or Completed, or Cancelled with reason “no-show” for a customer report |
| Main Flow | 1. Customer or provider submits one required text report. 2. Admin reads the report and records a resolution note. 3. Reporter is notified. |
| Alternate Flow | More than one report may be added to the same booking. |
| Post-condition | The issue has a resolution note. Booking status is unchanged. |
| Exceptions | A party who did not write the report cannot read it, except the admin. |

**UC-09 Mark no-show and suspend**

| Field | Detail |
| --- | --- |
| Use Case ID | UC-09 |
| Name | Mark no-show and suspend |
| Actor | Provider, admin |
| Pre-condition | Booking is Accepted and the start time has passed |
| Main Flow | 1. Provider marks no-show. 2. System sets Cancelled with reason “no-show” and adds one strike. 3. After three strikes, admin may suspend the customer. 4. Customer is notified of suspension. |
| Alternate Flow | Admin unsuspends the customer. Customer reports the no-show as an issue. |
| Post-condition | Strike count is updated. Suspension, if applied, blocks new bookings. |
| Exceptions | No-show before start time is rejected. Suspension is not automatic. |

**UC-10 Use the admin portal**

| Field | Detail |
| --- | --- |
| Use Case ID | UC-10 |
| Name | Use the admin portal |
| Actor | Admin |
| Pre-condition | Admin is logged in on the web portal |
| Main Flow | 1. Admin views users, bookings, and the three charts. 2. Admin manages service types and reviews. 3. Admin monitors issues. |
| Alternate Flow | Admin suspends or unsuspends a customer. |
| Post-condition | Platform records are updated. Booking status is unchanged by the admin. |
| Exceptions | Customer or provider cannot perform admin actions. |

### 4.3 Booking status table

See Section 3.6. That table is the required lifecycle.

---

## 5. External interface requirements

### 5.1 User interfaces

The interface language shall be English. The supervisor asked for each screen design in the SRS. The designs below use the SDD screen inventory. They do not add features. Demonstration names and prices are sample content. Customer and provider screens are Android phone layouts. Admin screens are desktop browser layouts. The visual system uses a mint page ground, forest-green headers, solid white rounded cards, and an orange accent for selected states. Search shows area, a pill search field, four category tiles, sort, and scanable provider cards.

| Screen | Actor | Required information and actions |
| --- | --- | --- |
| Register | Visitor | Name, email, password, phone, role customer or provider |
| Log in | All roles | Email and password |
| Password reset | Customer, provider | Email reset |
| Search | Public, customer, provider, admin | Service type, area, sort by price or rating |
| Provider profile | Public, customer, provider, admin | Visible offerings, prices, ratings, visible reviews, trust indicators |
| Provider profile edit | Provider | Photo, description, experience, coverage |
| Offerings | Provider | Service type, fixed price, duration, hide or edit |
| CNIC upload | Provider | Consent notice and one image |
| Booking request | Customer | Offering, date, start time, area, address, notes, privacy reminder |
| Booking list and detail | Customer, provider | Status, timeline; provider Pending view is redacted |
| Accept, reject, complete, cancel, no-show | Provider, customer | Allowed actions for the current status |
| Review | Customer | Rating 1 to 5, optional comment |
| Issue report | Customer, provider | One required text field |
| Notifications | Customer, provider | In-app list |
| Admin login | Admin | Email and password |
| Admin users | Admin | View users, strikes, suspend, unsuspend |
| Admin verification | Admin | Open CNIC image, approve, reject |
| Admin service types | Admin | Add, rename, disable |
| Admin bookings | Admin | Monitor bookings; no status change |
| Admin reviews and issues | Admin | Hide or unhide reviews; resolution notes |
| Admin charts | Admin | Bookings by status, providers by verification state, hidden reviews |

The screen designs follow. Canonical image files are in `docs/screens/`.

![Register](../screens/01-register.png)

![Log in](../screens/02-login.png)

![Password reset](../screens/03-password-reset.png)

![Search](../screens/04-search.png)

![Search empty](../screens/04-search-empty.png)

![Search loading](../screens/04-search-loading.png)

![Search error](../screens/04-search-error.png)

![Provider profile](../screens/05-provider-profile.png)

![Provider profile edit](../screens/06-provider-edit.png)

![Offerings](../screens/07-offerings.png)

![CNIC upload](../screens/08-cnic-upload.png)

![Booking request](../screens/09-booking-request.png)

![Booking list](../screens/10-booking-list.png)

![Booking Pending](../screens/10-booking-pending.png)

![Booking Accepted](../screens/10-booking-accepted.png)

![Provider requests](../screens/11-provider-requests.png)

![Provider requests empty](../screens/11-provider-requests-empty.png)

![Provider Pending actions](../screens/11-provider-actions.png)

![Provider Accepted actions](../screens/11-provider-accepted-actions.png)

![Review](../screens/12-review.png)

![Issue report](../screens/13-issue-report.png)

![Notifications](../screens/14-notifications.png)

![Notifications empty](../screens/14-notifications-empty.png)

![Admin login](../screens/15-admin-login.png)

![Admin users](../screens/16-admin-users.png)

![Admin verification](../screens/17-admin-verification.png)

![Admin service types](../screens/18-admin-types.png)

![Admin bookings](../screens/19-admin-bookings.png)

![Admin reviews and issues](../screens/20-admin-reviews.png)

![Admin charts](../screens/21-admin-charts.png)

### 5.2 Hardware interfaces

The Android app shall run on a phone with Android 8.0 or later. The admin portal shall run on a desktop computer with a browser. No other hardware interface is required.

### 5.3 Software interfaces

| Interface | Use |
| --- | --- |
| Supabase Auth | Email and password login, JWT session |
| PostgreSQL | Bookings, profiles, reviews, RLS, SQL functions |
| Supabase Storage | Profile photos and private CNIC images |
| Flutter / Flutter Web | Mobile app and admin portal |

There is no payment gateway, SMS API, or email notification API in the first version. Password reset uses the auth provider’s email reset.

### 5.4 Communication interfaces

Clients shall communicate with Supabase over HTTPS. No other protocol is required.

---

## 6. Non-functional requirements

| ID | Category | Requirement |
| --- | --- | --- |
| NFR-01 | Security | Passwords shall be handled by Supabase Auth. Role shall be stored in the database and shall not be client-writable. |
| NFR-02 | Security | Row Level Security shall enforce the permission matrix. Unauthorized requests shall be rejected even if a client button is shown. |
| NFR-03 | Privacy | A CNIC image shall be private, admin-only, and deleted after approve or reject. Demo data shall not use a real CNIC. |
| NFR-04 | Privacy | Full address and phone shall stay hidden from the provider until Accept. Booking address and phone shall stay with booking history. |
| NFR-05 | Time | All booking times shall be stored and shown in Asia/Karachi. |
| NFR-06 | Language | The interface language shall be English. |
| NFR-07 | Platform | The mobile app shall run on Android 8.0 or later. The admin portal shall work in a desktop browser as Flutter Web. |
| NFR-08 | Files | Profile photos and CNIC images shall be JPEG or PNG and at most 5 MB. |
| NFR-09 | Integrity | Overlapping Accepted bookings for the same provider shall be rejected by the database. |
| NFR-10 | Usability | A new user shall be able to complete search, booking, accept or reject, status follow, and review in the usability test. |
| NFR-11 | Reliability | The concurrency test shall produce exactly one Accepted booking in every run. |
| NFR-12 | Notifications | Notifications shall be in-app only. |

The proposal does not freeze a page-load time or an uptime percentage. Those numbers are not added here.

---

## 7. Other requirements

- Cash on service is the only payment method. The saved agreed price is the price record.
- Demonstration seed data shall include unverified and verified providers, an overlap rejection, a hidden review, a reported issue, and a no-show strike.
- At least 30 documented test cases shall cover the five booking statuses, Pending visibility, overlap including touching times, fixed-price copy, area search, verification and re-apply, review hiding, no-show appeal, suspension, and the permission matrix.
- Evaluation shall include the concurrency test, the permission test, and the usability test defined in Section 8.

### Optional, not in this SRS baseline

- Rule-based “Recommended” sorting using rating and completed jobs.
- Automatic expiry of unanswered requests after 24 hours. If later built, it adds an Expired status and the lifecycle is updated.

### Out of scope

- Online payment
- Live GPS tracking and map-based search
- Real-time chat
- AI-based matching
- Push and email notifications
- Quotation flow for custom-priced services
- Customer-facing website
- iOS release
- Operating a physical home-services business
- Nationwide deployment
- Travel time between areas
- Provider working-hour calendars
- Dual-role accounts
- Email confirmation
- Deletion of service types

### Deferred to the SDD

- System architecture and architecture diagram
- ERD, database schema, and data dictionary
- Exact redacted-read mechanism: view, split table, or security-definer function
- Exclusion-constraint SQL and isolation details
- Server-side mechanism that deletes the identity image
- Access-policy design
- Booking state diagram drawing
- Screen inventory drawings, wireframes, mockups, and navigation flow. Screen designs are now in Section 5.1.
- Flutter Web hosting and demo-day wake-up check

### Deferred to the test plan

- Concurrency-script fixture, repeat count, and client setup
- The full set of at least 30 test-case records

---

## 8. Evaluation and acceptance criteria

The first version is accepted when all of the following are true:

1. The functional requirements in Section 3 are implemented.
2. At least 30 documented test cases cover the items listed in Section 7, and the core use cases pass.
3. **Concurrency test:** one provider and at least 100 overlapping Pending bookings for the same time range. At least 100 simultaneous accept requests are sent, repeated several times. Every run produces exactly one Accepted booking. The other requests stay Pending.
4. **Permission test:** every unauthorized request in the permission matrix is rejected, including calls made with another user’s login.
5. **Usability test:** at least 8 participants, including at least 2 real service providers, complete search by service type and area, send a booking, accept or reject, follow status, and leave a review. Task completion rate, time per task, and a SUS score are recorded. The SUS score is 68 or higher.

---

## Appendix A: Requirements traceability matrix

Design elements and test-case IDs will be filled when the SDD and test plan are written. This matrix maps requirements to use cases now.

| Requirement ID | Use case | Design element | Test case |
| --- | --- | --- | --- |
| FR-01 to FR-07 | UC-01 | Deferred to SDD | Deferred to test plan |
| FR-08 to FR-10 | UC-02, UC-10 | Deferred to SDD | Deferred to test plan |
| FR-11 to FR-17 | UC-03 | Deferred to SDD | Deferred to test plan |
| FR-18 to FR-20 | UC-02 | Deferred to SDD | Deferred to test plan |
| FR-21 to FR-25 | UC-04 | Deferred to SDD | Deferred to test plan |
| FR-26 to FR-36 | UC-05, UC-06 | Deferred to SDD | Deferred to test plan |
| FR-37 to FR-41 | UC-07 | Deferred to SDD | Deferred to test plan |
| FR-42 to FR-50 | UC-08, UC-09 | Deferred to SDD | Deferred to test plan |
| FR-51 to FR-52 | UC-04 to UC-09 | Deferred to SDD | Deferred to test plan |
| FR-53 to FR-56 | UC-10 | Deferred to SDD | Deferred to test plan |
| FR-57 | Demonstration | Deferred to SDD | Deferred to test plan |
| NFR-01 to NFR-12 | UC-01 to UC-10 | Deferred to SDD | Deferred to test plan |
