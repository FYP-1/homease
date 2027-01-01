# Homease: revised proposal review and first-version scope freeze

**Document reviewed:** Homease – Project Proposal (revised, 7 pages)  
**Compared with:** original proposal (10 pages) and the 28 December 2026 proposal review  
**Course:** CSSE4183 – Final Year Project  
**Students:** Saif Haider Khan (R1F23UBSCS066), Talha Rehan (R1F23UBSCS116)  
**Supervisor:** Prof. Hamza Niaz  
**Review date:** 1 January 2027  
**Updated:** 1 January 2027, after the proposal was finalized  
**Purpose:** freeze first-version scope. The gaps that blocked the SRS are now closed in `docs/homease-proposal-final.md`.

This note records the first-version freeze. The closed decisions in Sections 4 and 5 are written into the final proposal. Design choices that belong in the SDD are named separately and are not treated as SRS blockers.

---

## 1. Verdict

The revised proposal is ready to freeze as the first-version feature baseline.

The 28 December review asked for a short addendum before requirements freeze: corrected problem statement, booking state machine, one price rule, area vocabulary, Pending versus Accepted visibility, identity-document cardinality, service-type taxonomy, a permission-matrix outline, and a build order that verifies providers before public search. The revision writes those decisions into the proposal itself.

The first version can now be frozen as: a comparison marketplace for independent, admin-verified providers in Islamabad and Rawalpindi; Flutter Android app for customers and providers; Flutter Web admin portal; Supabase backend; cash on service; five booking statuses; fixed prices; duration-based overlap prevention.

The gaps that blocked the SRS were missing policy, not missing features. Those decisions are now written into the final proposal. The SRS can start from that document.

**Recommendation:** use `docs/homease-proposal-final.md` as the requirements baseline.

---

## 2. What the revision closed

| 28 December gap | Revised proposal |
| --- | --- |
| Section 2 denied that a local app exists | Mahir Company is named. The gap is comparison of independent providers, booking records, and structured reviews. |
| Booking state machine promised, not written | Five statuses, actors, allowed from-states, terminal rules, and admin does not change status. |
| Starting price versus no quotation flow | Every offering has one fixed price. Agreed price is copied at request time. No on-site price change. |
| Area was not a data model | Fixed list of Islamabad and Rawalpindi sectors and areas. Same list for coverage and search. No free text. |
| Pending visibility unspecified | Provider sees service, date, time, area, and notes. Full address and phone appear only after Accept. |
| “Users can only access their own data” | Role-and-resource rule: public catalogue, own private data, assigned bookings, admin-wide data. |
| Identity documents plural versus one image | One identity document image. Re-apply after reject. |
| Category versus searchable service type | Search is by service type: plumbing, electrical, AC, cleaning. Each type belongs to one of two groups. |
| Overlap rules incomplete | Only Accepted occupies the calendar. Pending may overlap. Touching end and next start is allowed. Asia/Karachi. Duration copied onto the booking. No travel buffer. No working hours. |
| RLS claimed to hide columns | Redacted booking read is named. RLS is not used alone to hide address and phone. |
| Document deletion depended on the admin screen | Server-side deletion. Retry if deletion fails. Demo data never uses a real identity document. |
| Permission test unbounded | Permission outline in Section 5. Test uses another user’s login, not only hidden buttons. |
| Review moderation undefined | Hide. Hidden reviews leave the public profile and the average. Customer cannot edit after submit. Completed booking may still be reviewed after an issue. |
| Strikes and suspension lacked a threshold | Three strikes allow admin suspension. Suspended customer cannot create new bookings. No-show is Cancelled with reason “no-show”. |
| Notification events unnamed | Short event and recipient list. In-app only. |
| Charts and “manage users” unbounded | Three named charts. Admin views users and may suspend after three no-show strikes. |
| Auth method and admin bootstrap unnamed | Email and password. First admin created once in the database. Public apps cannot create an admin. |
| Search built before verification | Build order puts a minimal admin verification path before public search. |
| Travel time and working hours undeclared | Both are out of scope. |
| Interface language unstated | English. |

The technical core is unchanged and still the right core: database-enforced overlap, role checks in the database, delayed reveal of address and phone, and private identity-image handling.

---

## 3. Frozen first-version scope

Anything not listed in 3.1 is outside the first version, unless it is listed as optional in 3.2. Optional work starts only after the booking lifecycle, access rules, and identity-image deletion already work.

### 3.1 In the first version

**Product and users**

- Flutter Android app for customers and providers.
- Flutter Web admin portal for desktop browsers.
- Supabase: PostgreSQL, Auth with email and password, Storage, Row Level Security, SQL functions.
- Three roles: customer, provider, administrator. Role is stored in the database and cannot be changed by the client.
- Anyone, including a visitor who is not logged in, may read the public catalogue: verified provider profiles, offerings, ratings, and visible reviews.
- Interface language: English.
- Initial region: Islamabad and Rawalpindi.
- Payment: cash on service. The saved agreed price is the price record.

**Accounts**

- Registration, login, and logout with email and password.
- Customers and providers use the mobile app. The admin uses the web portal.
- The first admin account is created once in the database before demonstration. The public apps cannot create an admin.
- Authorization is enforced in the database.

**Service types and areas**

- Admin-managed service types: plumbing, electrical, AC, and cleaning.
- Each type belongs to one of two groups: home maintenance and repair, or cleaning.
- The admin may add further service types later as data.
- Area is a fixed list of Islamabad and Rawalpindi sectors and areas. The same list is used for provider coverage and customer search. Free-text area names are not used.

**Providers**

- Provider registration and profile: photo, description, experience.
- Offerings with a fixed price and an estimated duration.
- Coverage chosen from the fixed area list.
- An unverified provider can log in, edit the profile, add offerings, and upload the identity image.
- An unverified provider does not appear in public search.
- A rejected provider may upload a new image and apply again.

**Verification**

- Admin verifies from one identity document image, after the provider has seen a consent notice.
- The file is kept in private storage, readable only by the admin, and is never public.
- When the admin records approve or reject, the image is deleted by a server-side step. Closing the admin page does not leave the file in storage.
- If deletion fails, the file stays private and deletion is retried.
- Only verified status, date, and admin ID are kept.
- Verified means an admin has seen the identity image. It is not a skill test or a trade licence.
- Demo data never uses a real identity document.

**Search and profiles**

- Search by service type and area.
- Sort by the fixed price of the matching offering, or by the provider’s average rating.
- Provider profile pages show offerings, fixed prices, ratings, and visible reviews.
- Trust indicators: verified badge, average rating, and completed jobs.

**Booking**

- The customer chooses an offering, date, start time, area, full address, and notes.
- Agreed price is copied from the offering’s fixed price and saved on the booking.
- Duration is copied from the offering onto the booking at request time and is not edited later.
- The provider accepts or rejects.
- Cancellation requires a reason. Booking history is kept.
- Timestamped timeline of every status change.

**Pending visibility**

- While a booking is Pending, the assigned provider may see the service, date, time, area, and notes.
- Full street address and the customer’s phone number appear to that provider only after Accept.
- The customer and the admin can read the full booking they are allowed to see.
- The provider’s Pending read is redacted. Row Level Security alone is not used to hide those columns.

**Lifecycle (frozen)**

| Status | Who can set it | From | Rule |
| --- | --- | --- | --- |
| Pending | Customer | New request | Does not occupy the calendar. Several Pending requests may overlap. |
| Accepted | Provider | Pending | Occupies the calendar. Full address and phone become visible to that provider. |
| Rejected | Provider | Pending | Terminal. The customer may send a new request later. |
| Completed | Provider | Accepted | Terminal for status. The customer may then review. |
| Cancelled | Customer or provider | Pending or Accepted | Requires a reason. Terminal. A provider no-show mark also sets Cancelled. |

- The admin monitors bookings and records issue notes. The admin does not change booking status.
- After Completed, the status stays Completed even if an issue is reported.
- The agreed price stays the fixed price copied at request time.

**Overlap (frozen)**

- Only Accepted bookings occupy the provider’s calendar.
- End time is start time plus the duration copied onto the booking.
- Two Accepted bookings of the same provider may touch and may not overlap.
- A Pending request may overlap an Accepted booking or another Pending request.
- When the provider accepts, the database rejects the accept if the new range would overlap another Accepted booking of the same provider.
- Overlap uses the copied duration, not the actual finish time.
- All times use Asia/Karachi.
- No travel buffer and no working-hours check. A provider who cannot take a requested time rejects the request.

**Issues, no-shows, and suspension**

- A customer or provider may report an issue on an Accepted or Completed booking.
- The admin records a resolution note. The booking status does not change because of the report.
- After the start time, the provider may mark a customer no-show on an Accepted booking.
- The booking becomes Cancelled with reason “no-show”, and the customer receives one strike.
- Three strikes allow the admin to suspend the customer.
- A suspended customer cannot create new bookings.
- The customer may report the no-show as an issue. The admin’s note is the record of that review.
- No extra booking statuses are added for disputes or no-shows.

**Reviews**

- One review per Completed booking.
- A Completed booking may still be reviewed after an issue is reported.
- Rating averages are calculated automatically.
- The admin can hide a review.
- A hidden review is not shown on the public profile and does not count toward the average.
- The customer cannot edit a review after submit.

**Notifications**

In-app list only. No push and no email. Events:

- New Pending request: provider
- Accept, Reject, Complete, or Cancel: the other party
- Verification approve or reject: provider
- Issue resolved: the person who reported it
- Account suspended: the customer

**Admin portal**

- View users
- Suspend a customer after three no-show strikes
- Verify providers
- Manage service types
- Monitor bookings
- Hide reviews
- Three charts: bookings by status, providers by verification state, and reviews currently hidden

**Access outline frozen for the permission test**

The permission outline in revised proposal Section 5 is the minimum test set. The test runs unauthorized calls with another user’s login.

**Evaluation frozen**

- At least 30 documented test cases, including the five statuses, Pending visibility, overlap including touching times, fixed-price copy, area search, verification and re-apply, review hiding, and the permission outline.
- Concurrency test: at least 100 simultaneous accept requests for overlapping Pending bookings of one provider produce exactly one Accepted booking. Other requests stay Pending.
- Permission test: every unauthorized request in the permission outline is rejected.
- Usability test: at least 8 participants, including at least 2 real service providers; task completion rate and System Usability Scale score of 68 or higher.

**Seed data frozen**

Demonstration data includes unverified and verified providers, an overlap rejection, a hidden review, a reported issue, and a no-show strike. No real identity documents.

### 3.2 Optional, not in the frozen first version

These stay out unless the core path already works. They are not part of the SRS baseline.

- Rule-based “Recommended” sorting using rating and completed jobs.
- Automatic expiry of unanswered requests after 24 hours. If later accepted, it adds an Expired status and the lifecycle is updated.

### 3.3 Out of the first version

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

### 3.4 Build order frozen with the scope

1. Database schema, email/password login, and access rules  
2. Provider profiles and a minimal admin verification path  
3. Public search by service type and area  
4. Booking flow, redacted Pending read, overlap rule, and status timeline  
5. Reviews and the rest of the admin portal, including charts  
6. Notifications and seed data  

Feature freeze at the end of implementation. Optional features are not started unless this core path already works.

---

## 4. Contradictions, now closed

1. **No-show appeal.** An issue may be reported on Accepted, Completed, or Cancelled-with-reason-“no-show”.
2. **Suspension.** Three strikes allow the admin to suspend. Suspension is not automatic.

---

## 5. Gaps closed in the final proposal

The decisions below are now part of the first-version baseline.

1. **Area list.** Islamabad: F-6, F-7, F-8, F-10, F-11, G-9, G-10, G-11, I-8, Blue Area. Rawalpindi: Saddar, Satellite Town, Bahria Town, DHA, Chaklala, Westridge.
2. **Identity document.** One CNIC front image. Unreadable images are rejected; the provider may upload again.
3. **Registration fields.** Customer and provider: full name, email, password, phone. Admin: email and password.
4. **Roles.** One account, one role.
5. **Auth extras.** Password reset by email. Email confirmation is not required in v1.
6. **Groups.** Admin labels only. Customers search by service type.
7. **Offerings.** Several offerings allowed, including more than one of the same type. Price in whole PKR above zero. Duration 30 minutes to 8 hours, in 30-minute steps. Edit or hide allowed; existing bookings keep copied price and duration. Sort uses the lowest visible matching price.
8. **Request constraints.** Start in the future, 30-minute marks, at most 14 days ahead, area must be in the provider’s coverage.
9. **Pending identity.** Provider sees the customer’s full name. Address and phone stay hidden. The form tells the customer not to put address or phone in notes.
10. **Completion.** Only after the start time.
11. **Cancellation.** Required free-text reason. Only the no-show action may set “no-show”. Provider cancel of Accepted has no strike.
12. **No-show window.** After start time, while still Accepted.
13. **Issues.** One required text field. More than one report allowed. Reporter and admin can read.
14. **Suspension.** Not automatic. Suspended customer can log in, view history, cancel, and review; cannot create a booking. Admin can unsuspend. Customer and admin see strikes.
15. **Reviews.** Whole number 1 to 5. Comment optional. No visible reviews: “No ratings yet”, sort as 0. Admin can unhide.
16. **Completed jobs.** Count of Completed bookings.
17. **Service types.** Add, rename, or disable. Disabled types leave search. No delete in v1.
18. **Permission matrix.** Expanded in the final proposal Section 5.
19. **NFRs.** Android 8.0 or later. JPEG or PNG, max 5 MB. Address and phone kept with booking history. Notifications in-app only.

---

## 6. Not required before the SRS

These belong in the SDD, test plan, or demo notes.

- Exact redacted-read mechanism: view, split table, or security-definer function
- Exclusion-constraint SQL and isolation details
- The server-side mechanism that deletes the identity image
- Flutter Web hosting and the demo-day wake-up check
- Concurrency-script fixture, repeat count, and client setup
- Wireframes
- Whether Recommended sorting or 24-hour expiry is later attempted

The repository README still describes search “by category.” That wording should be aligned with the frozen service-type search when documentation is next updated. It does not block the SRS.

---

## 7. SRS baseline

Write the SRS from:

- `docs/homease-proposal-final.md`
- the frozen scope in Section 3 of this note
- the closed decisions in Sections 4 and 5

No new first-version feature is required.
