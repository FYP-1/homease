# Software Design Document (SDD)

**Project:** Homease – Design and Development of a Home Services Booking and Management System with a Mobile App and an Admin Web Portal

**Course:** CSSE4183 – Final Year Project

**Version:** 1.2

**Prepared by:** Saif Haider Khan / R1F23UBSCS066, Talha Rehan / R1F23UBSCS116

**Supervisor:** Prof. Hamza Niaz

**Date:** 01/01/2027

**Status:** SDD draft for review. Design is taken from SRS version 1.2. Screen designs are included in Section 5.2. Architecture and data requirements remain those of version 1.0.

Based on the course SDD template, Template 3.

## Version history

| Version | Date | Author | Description |
| --- | --- | --- | --- |
| 1.0 | 01/01/2027 | Saif Haider Khan, Talha Rehan | Initial SDD from accepted SRS version 1.2 |
| 1.1 | 01/01/2027 | Saif Haider Khan, Talha Rehan | Added screen designs in Section 5.2. Design requirements are unchanged from version 1.0. |
| 1.2 | 01/01/2027 | Saif Haider Khan, Talha Rehan | Redesigned Section 5.2 mockups. Design requirements are unchanged from version 1.0. |

---

## 1. Introduction

### 1.1 Purpose

This SDD states how the first version of Homease shall be built. It is the design baseline for implementation and testing. The intended readers are the supervisor, the two developers, and anyone who later implements or tests the system.

This document specifies architecture, data design, behaviour, interface inventory, security, and the design decisions deferred by the SRS. It does not add features. It does not change SRS version 1.2.

### 1.2 Scope

Homease is a comparison marketplace for independent household-service providers in Islamabad and Rawalpindi. Customers and providers use a Flutter Android app. The administrator uses a Flutter Web portal. The backend is Supabase: Auth, PostgreSQL, Storage, Row Level Security, SQL functions, and one Edge Function for identity-image deletion.

The design covers only the frozen first version: registration and login, provider profiles and offerings, CNIC verification, search, the five-status booking lifecycle, Pending address and phone redaction, overlap prevention, reviews, issues, no-shows, strikes, suspension, in-app notifications, the admin portal, and demonstration seed data.

Out of scope remains as in the SRS: online payment, maps, chat, AI matching, push and email notifications, quotations, a customer website, iOS, travel buffers, and provider working-hour calendars.

### 1.3 Definitions and abbreviations

| Term | Definition |
| --- | --- |
| SDD | Software Design Document |
| SRS | Software Requirements Specification |
| RLS | Row Level Security |
| CNIC | Computerized National Identity Card |
| PKR | Pakistani Rupee |
| JWT | JSON Web Token issued by Supabase Auth |
| Redacted booking read | The provider read that omits full address and phone while a booking is Pending |
| Contact released | The booking flag set on Accept, after which the assigned provider may read address and phone |
| Edge Function | A server-side Supabase function that can use the service-role key |
| Riverpod | The Flutter state-management library named in the proposal |

---

## 2. System architecture

### 2.1 Architectural style

Homease uses a client-server style with a three-layer Flutter client.

The clients are Flutter Android for customers and providers, and Flutter Web for the admin. Each client uses Riverpod notifiers for UI state, repositories for data access, and `supabase_flutter` for Auth, database, and Storage calls. The clients hold only the publishable key.

The server is Supabase. PostgreSQL stores the data and enforces booking rules, overlap, and the permission matrix. Auth issues the session. Storage holds profile photos and CNIC images. One Edge Function performs the verification decision and deletes the CNIC image, because Storage deletion must continue even if the admin closes the page.

This style is chosen because the SRS requires database-enforced access and booking rules, and because the proposal already names Flutter, Riverpod, and Supabase. A custom application server is not added.

### 2.2 Architecture diagram

![Homease architecture](architecture.png)

Clients call Supabase over HTTPS. Booking status changes go through SQL functions. Catalogue reads go through RLS-protected tables and views. CNIC deletion goes through the Edge Function.

### 2.3 Module decomposition

| Module | Responsibility |
| --- | --- |
| Authentication | Register a customer or provider, log in, log out, and reset a customer or provider password. Read role from `profiles`. |
| Catalogue | Search verified providers by service type and area. Sort by lowest visible matching price or average rating. Show visible offerings and visible reviews. |
| Provider setup | Edit profile, coverage, offerings, and photo. Upload one CNIC image after consent. Re-apply after reject. |
| Booking | Create a Pending request, show the timeline, and run accept, reject, complete, cancel, and customer no-show. |
| Reviews and issues | Submit one review per Completed booking. Report an issue. Let the admin hide a review or record a resolution note. |
| Notifications | Write and read the in-app notification list. |
| Admin portal | View users, verify providers, manage service types, monitor bookings, hide reviews, suspend or unsuspend, and show the three charts. |
| Data and access | Tables, RLS, grants, SQL functions, exclusion constraint, and Storage policies. |
| Verification function | Admin-only Edge Function that records the decision and deletes the CNIC image. |

Flutter layout, one codebase, two entry points:

- `lib/main_mobile.dart` for the Android app
- `lib/main_admin.dart` for the Flutter Web portal
- `lib/ui/` views
- `lib/state/` Riverpod notifiers
- `lib/data/` repositories and Supabase services
- `lib/domain/` plain models

Views do not call Supabase. Notifiers call repositories. Booking writes call SQL functions, not direct status updates.

---

## 3. Data design

### 3.1 Entity relationship diagram

![Homease ERD](erd.png)

`auth.users` holds email and password. `profiles.id` equals `auth.users.id`. Address and phone for a booking live in `booking_contacts`, not in `bookings`, so a Pending provider read can omit that row. CNIC files live only in the private `cnic` bucket until the decision.

### 3.2 Data dictionary

Identifiers that clients see use `uuid`, matching `auth.users.id`. Lookup tables use `bigint` identity keys. Times use `timestamptz` and are shown in Asia/Karachi. Prices are whole PKR stored as `integer`.

| Table | Column | Type | Constraints | Description |
| --- | --- | --- | --- | --- |
| profiles | id | uuid | PK, FK auth.users | Account id |
| profiles | role | text | NOT NULL, check customer/provider/admin | One role. Client cannot update. |
| profiles | full_name | text | NOT NULL | Registration name |
| profiles | phone | text | NOT NULL | Registration phone |
| profiles | strike_count | integer | NOT NULL, default 0 | Customer no-show strikes |
| profiles | suspended | boolean | NOT NULL, default false | Admin suspension flag |
| areas | id | bigint | PK identity | Fixed area id |
| areas | city | text | NOT NULL | Islamabad or Rawalpindi |
| areas | name | text | NOT NULL, unique with city | Area name from the frozen list |
| service_types | id | bigint | PK identity | Service type id |
| service_types | name | text | NOT NULL, unique | Plumbing, electrical, AC, cleaning, or a later admin type |
| service_types | group_name | text | NOT NULL | Admin label only |
| service_types | disabled | boolean | NOT NULL, default false | Disabled types leave search and new offerings |
| provider_profiles | provider_id | uuid | PK, FK profiles | Provider account |
| provider_profiles | photo_path | text | NULL | Path in `profile-photos` |
| provider_profiles | description | text | NULL | Public description |
| provider_profiles | experience | text | NULL | Public experience text |
| provider_profiles | verification_status | text | NOT NULL, check unverified/pending/verified/rejected | Listing uses verified only |
| provider_coverage | provider_id | uuid | PK part, FK provider_profiles | Provider |
| provider_coverage | area_id | bigint | PK part, FK areas | Covered area |
| offerings | id | uuid | PK | Offering id |
| offerings | provider_id | uuid | NOT NULL, FK provider_profiles | Owner |
| offerings | service_type_id | bigint | NOT NULL, FK service_types | Type |
| offerings | price_pkr | integer | NOT NULL, check > 0 | Fixed price |
| offerings | duration_minutes | integer | NOT NULL, check 30 to 480 and multiple of 30 | Duration |
| offerings | hidden | boolean | NOT NULL, default false | Hidden offerings leave search, profile, and new bookings |
| bookings | id | uuid | PK | Booking id |
| bookings | customer_id | uuid | NOT NULL, FK profiles | Customer |
| bookings | provider_id | uuid | NOT NULL, FK provider_profiles | Assigned provider |
| bookings | offering_id | uuid | NOT NULL, FK offerings | Offering at request time |
| bookings | service_type_id | bigint | NOT NULL, FK service_types | Copied type |
| bookings | area_id | bigint | NOT NULL, FK areas | Booking area |
| bookings | start_at | timestamptz | NOT NULL | Start time |
| bookings | duration_minutes | integer | NOT NULL | Copied duration |
| bookings | agreed_price_pkr | integer | NOT NULL | Copied price |
| bookings | notes | text | NULL | Customer notes |
| bookings | status | text | NOT NULL, check five statuses | Pending, Accepted, Rejected, Completed, Cancelled |
| bookings | cancel_reason | text | NULL | Required when Cancelled |
| bookings | contact_released | boolean | NOT NULL, default false | True after Accept |
| bookings | occupied_range | tstzrange | NOT NULL | Half-open range from start_at for duration_minutes |
| bookings | created_at | timestamptz | NOT NULL | Request time |
| booking_contacts | booking_id | uuid | PK, FK bookings | Same booking |
| booking_contacts | full_address | text | NOT NULL | Street address |
| booking_contacts | phone | text | NOT NULL | Customer phone copied onto the booking |
| booking_events | id | bigint | PK identity | Timeline id |
| booking_events | booking_id | uuid | NOT NULL, FK bookings | Booking |
| booking_events | status | text | NOT NULL | Status after the change |
| booking_events | actor_id | uuid | NOT NULL, FK profiles | Who caused the change |
| booking_events | created_at | timestamptz | NOT NULL | Event time |
| reviews | id | uuid | PK | Review id |
| reviews | booking_id | uuid | NOT NULL, unique, FK bookings | One review per booking |
| reviews | customer_id | uuid | NOT NULL, FK profiles | Author |
| reviews | provider_id | uuid | NOT NULL, FK provider_profiles | Reviewed provider |
| reviews | rating | integer | NOT NULL, check 1 to 5 | Whole-number rating |
| reviews | comment | text | NULL | Optional comment |
| reviews | hidden | boolean | NOT NULL, default false | Hidden reviews leave the average |
| issues | id | uuid | PK | Issue id |
| issues | booking_id | uuid | NOT NULL, FK bookings | Booking |
| issues | reporter_id | uuid | NOT NULL, FK profiles | Reporter |
| issues | body | text | NOT NULL | One required text field |
| issues | resolution_note | text | NULL | Admin note |
| issues | created_at | timestamptz | NOT NULL | Report time |
| notifications | id | uuid | PK | Notification id |
| notifications | user_id | uuid | NOT NULL, FK profiles | Recipient |
| notifications | event | text | NOT NULL | Event name from the SRS table |
| notifications | booking_id | uuid | NULL, FK bookings | Related booking if any |
| notifications | created_at | timestamptz | NOT NULL | Created time |
| verification_decisions | id | bigint | PK identity | Decision id |
| verification_decisions | provider_id | uuid | NOT NULL, FK provider_profiles | Provider |
| verification_decisions | admin_id | uuid | NOT NULL, FK profiles | Admin who decided |
| verification_decisions | status | text | NOT NULL, check verified/rejected | Decision |
| verification_decisions | decided_at | timestamptz | NOT NULL | Decision time |
| verification_decisions | image_deleted | boolean | NOT NULL, default false | True after Storage delete succeeds |

Seed rows insert the 16 frozen areas and the four initial service types. Demonstration data uses no real CNIC image.

Indexes: foreign keys used in search and booking lists; a partial index on `bookings (provider_id, start_at)` where status = `Accepted`; a partial index on visible offerings.

---

## 4. Behavioural and structural design

### 4.1 Class diagram

![Homease class diagram](class-diagram.png)

Riverpod notifiers hold screen state. Repositories hide Supabase calls. Domain classes match the tables the screens need. Status changes are methods on `BookingRepository` that call SQL functions.

### 4.2 Sequence diagrams

One diagram is given for each use case UC-01 to UC-10.

![UC-01 Register and log in](seq-uc01.png)

![UC-02 Search and view a provider](seq-uc02.png)

![UC-03 Profile and verification](seq-uc03.png)

![UC-04 Request a booking](seq-uc04.png)

![UC-05 Accept or reject](seq-uc05.png)

![UC-06 Complete or cancel](seq-uc06.png)

![UC-07 Review](seq-uc07.png)

![UC-08 Report and resolve an issue](seq-uc08.png)

![UC-09 No-show and suspend](seq-uc09.png)

![UC-10 Admin portal](seq-uc10.png)

### 4.3 Activity diagrams

![Search and book activity](activity-search.png)

![Booking activity](activity-booking.png)

![Verification activity](activity-verification.png)

### 4.4 State diagram

![Booking state diagram](booking-state.png)

Allowed transitions:

| From | To | Who | Rule |
| --- | --- | --- | --- |
| New request | Pending | Customer | Does not occupy the calendar |
| Pending | Accepted | Assigned provider | Exclusion constraint; contact released |
| Pending | Rejected | Assigned provider | Terminal |
| Pending | Cancelled | Customer or assigned provider | Reason required |
| Accepted | Completed | Assigned provider | Only after start time |
| Accepted | Cancelled | Customer or assigned provider | Reason required; ordinary cancel is not no-show |
| Accepted | Cancelled | Assigned provider | Customer no-show after start time; reason `no-show`; one strike |

The admin cannot change booking status. Rejected, Completed, and Cancelled are terminal.

---

## 5. User interface design

### 5.1 Screen inventory

The inventory follows SRS section 5.1. Layouts are not designed in this draft.

| Screen | Purpose | Linked use case |
| --- | --- | --- |
| Register | Create a customer or provider account | UC-01 |
| Log in | Start a session for any role | UC-01 |
| Password reset | Email reset for customer or provider | UC-01 |
| Search | Find verified providers by type and area | UC-02 |
| Provider profile | Compare visible offerings, prices, ratings, and reviews | UC-02 |
| Provider profile edit | Edit photo, description, experience, and coverage | UC-03 |
| Offerings | Create, edit, or hide an offering | UC-03 |
| CNIC upload | Consent notice and one identity image | UC-03 |
| Booking request | Create a Pending booking | UC-04 |
| Booking list and detail | Status, timeline, and redacted provider Pending view | UC-04, UC-05, UC-06 |
| Accept, reject, complete, cancel, no-show | Allowed actions for the current status | UC-05, UC-06, UC-09 |
| Review | Rating 1 to 5 and optional comment | UC-07 |
| Issue report | One required text field | UC-08 |
| Notifications | In-app list | UC-04 to UC-09 |
| Admin login | Admin email and password | UC-01, UC-10 |
| Admin users | View users, strikes, suspend, unsuspend | UC-09, UC-10 |
| Admin verification | Open CNIC image, approve, reject | UC-03 |
| Admin service types | Add, rename, disable | UC-10 |
| Admin bookings | Monitor bookings; no status change | UC-10 |
| Admin reviews and issues | Hide or unhide reviews; resolution notes | UC-07, UC-08, UC-10 |
| Admin charts | Bookings by status, providers by verification state, hidden reviews | UC-10 |

### 5.2 Wireframes / mockups

The screen designs below match the inventory in Section 5.1. They use one visual system: 8-point spacing, a mint page ground, forest-green headers, solid white rounded cards, an orange accent for selected states, and real Homease content. They do not add features. Demonstration names and prices are sample content. Empty, loading, error, Pending, and Accepted states are included where they change the task. Canonical image files are in `docs/screens/`.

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

### 5.3 Navigation flow

![Homease navigation flow](navigation.png)

A public visitor can open Search and Provider profile. Booking request requires a logged-in customer who is not suspended. Provider setup and request handling require a logged-in provider. The admin portal requires admin login on Flutter Web. After login, each role opens its own home: customer search, provider requests, or admin users.

---

## 6. Security design

### 6.1 Authentication

Supabase Auth stores passwords and issues the JWT. Email confirmation is off. Public registration can create only a customer or a provider. A trigger on `auth.users` inserts `profiles` with the chosen role. The first admin is inserted once in the database. Role is not stored in user-editable `user_metadata`. Clients cannot update `profiles.role`.

Password reset by email is offered to customers and providers only. Admin password recovery is not added, because the SRS does not specify it.

### 6.2 Authorization

Every table in `public` has RLS enabled and forced. Grants give `anon` and `authenticated` only the table access the permission matrix needs. Policies use `TO anon` or `TO authenticated` and an ownership predicate. `(select auth.uid())` is used so the function is not called once per row.

The permission matrix in SRS section 3.14 is the access rule. Hidden buttons are not the control. A call with another user’s login is rejected by RLS or by the SQL function.

### 6.3 Pending address and phone redaction

RLS hides whole rows. It cannot hide selected columns. `bookings` therefore stores no address or phone. Those values live in `booking_contacts`.

- The customer who owns the booking can read the contact row.
- The admin can read the contact row.
- The assigned provider can read the contact row only when `bookings.contact_released` is true.
- Accept sets `contact_released` to true in the same transaction.
- Reject, or cancel while still Pending, leaves `contact_released` false.

The provider Pending read returns name, service, date, time, area, and notes from `bookings`, and does not return the contact row.

### 6.4 CNIC privacy and deletion

The `cnic` bucket is private. The provider may upload one JPEG or PNG file of at most 5 MB to a path that starts with the provider id. Only the admin may read that object. Profile photos use a separate private bucket `profile-photos`. A photo is readable by the owner, the admin, or anyone if the provider is verified.

Approve or reject calls the Edge Function `decide-verification`. The function checks that the caller is an admin, writes `verification_decisions`, updates `provider_profiles.verification_status`, deletes the Storage object with the service-role key, and sets `image_deleted`. If deletion fails, the file stays private and the function retries. Closing the admin page does not leave deletion to the client. After a successful decision, only status, date, and admin id remain. Demo data uses no real CNIC image.

### 6.5 Validation and secrets

The database checks price, duration, area, start time, status transitions, and file metadata where Storage policies can see them. The clients also check the same rules for earlier error messages. The service-role key stays in the Edge Function environment. It is never placed in Flutter code or in the repository.

### 6.6 Backups

The first version uses the hosted Supabase project backups. No extra backup product is added. Demonstration can recreate seed data from the repository seed script.

---

## 7. Design decisions and constraints

### 7.1 Redacted booking read

Chosen: split table `booking_contacts`.

Rejected alternatives:

- A view alone. A `security_invoker` view still needs SELECT on the base table, so the provider could read the hidden columns from the table.
- A `SECURITY DEFINER` function in `public`. That function would be callable as a public API and would bypass RLS unless written with great care.

The split table lets RLS hide the whole contact row until Accept.

### 7.2 Overlap exclusion and isolation

Chosen: a PostgreSQL exclusion constraint on Accepted bookings.

The design enables `btree_gist` and stores the occupied range as `tstzrange(start_at, start_at + duration_minutes, '[)')`. The half-open range lets one booking end at 11:00 and the next start at 11:00. The constraint is:

`EXCLUDE USING gist (provider_id WITH =, occupied_range WITH &&) WHERE (status = 'Accepted')`

Pending bookings are outside the constraint, so they may overlap. Accept runs in one transaction at the default Read Committed isolation. Two concurrent accepts that would overlap cannot both commit. One succeeds. The other fails the constraint and stays Pending. The concurrency test of at least 100 simultaneous accepts must produce exactly one Accepted booking.

Rejected alternative: an application-only overlap check. Two clients could both see a free slot and both accept.

### 7.3 Server-side CNIC deletion

Chosen: Edge Function `decide-verification` using the service-role key after an admin check.

Rejected alternatives:

- Delete from the Flutter admin page. Closing the page can leave the file in Storage.
- A database trigger alone. PostgreSQL cannot reliably finish a Storage delete after the admin response.

If deletion fails, the image stays private and deletion is retried. The provider remains rejected or verified according to the saved decision.

### 7.4 Access-policy design

Chosen: RLS plus grants, with SQL functions for booking writes.

- Catalogue tables and views are readable by `anon` and `authenticated` only for verified providers, visible offerings, and visible reviews.
- Private profile rows are readable by the owner and the admin.
- Providers cannot SELECT another provider’s offerings for edit.
- Booking inserts and status changes go through functions that check role, ownership, time, suspension, and the exclusion constraint.
- `booking_contacts` policies follow Section 6.3.
- Storage policies follow Section 6.4.
- Admin chart queries are admin-only.

Rejected alternative: enforce the matrix only in Flutter. A direct API call would bypass the screens.

### 7.5 Other constraints

- Flutter Android, Android 8.0 or later; Flutter Web admin in a desktop browser.
- Riverpod for client state.
- Times stored and shown in Asia/Karachi.
- No working-hour calendar and no travel buffer.
- Flutter Web is built as static files and hosted as a static site for demonstration. The demo uses the hosted Supabase project. A separate wake-up service is not required if that project stays available.
- SRS version 1.2 stays unchanged until a later screen-design pass is requested.

### 7.6 Trace to deferred SRS items

| SRS deferred item | Where this SDD closes it |
| --- | --- |
| System architecture and architecture diagram | Section 2 |
| ERD, database schema, and data dictionary | Section 3 |
| Redacted-read mechanism | Sections 6.3 and 7.1 |
| Exclusion-constraint SQL and isolation | Section 7.2 |
| Server-side CNIC deletion | Sections 6.4 and 7.3 |
| Access-policy design | Sections 6.2 and 7.4 |
| Booking state diagram | Section 4.4 |
| Screen inventory and navigation flow | Section 5 |
| Wireframes and mockups | Section 5.2 |
| Flutter Web hosting and demo-day wake-up | Section 7.5 |
