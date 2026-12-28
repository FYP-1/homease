# Homease — Project Context and Current Status

## Purpose and scope
Homease is a CSSE4183 FYP home-services marketplace. Customers and providers use Flutter mobile; admins use Flutter Web. Supabase will later provide Auth, PostgreSQL, Storage, RLS, and SQL functions. Initial categories: maintenance/repair and cleaning. Area: Islamabad and Rawalpindi. Payment: cash on service.

## Completed deliverables
Original proposal and approved front-end blueprint (Phases 1–7) exist outside this text branch and are included in the full review ZIP. Four UML use case diagrams and this Flutter mock-data prototype are included.

## Confirmed baseline
- Guests browse verified listings/profiles; login is required to book.
- Mobile roles are Customer or Provider; role changes in the UI are demo-only. Admins are privately provisioned and cannot arbitrarily edit statuses.
- Five statuses: Pending, Accepted, Rejected, Completed, Cancelled. Customer cancels Pending/Accepted with reason; provider cancels assigned Accepted with reason. Provider completes Accepted. Rejected/Completed/Cancelled are terminal.
- Agreed price and duration are snapshots. Only Accepted bookings occupy conflict ranges. Provider address/phone access is only during Accepted.
- Only verified providers are public. Verification needs consent and one image; approval commits only after document deletion is confirmed. Only status, date, and admin ID are retained.
- One review per own Completed booking. Reviews publish immediately; hidden reviews are excluded from public lists/averages. Key in-app notifications: Accepted, Rejected, Completed, Cancelled.
- No-show is a separate strike flag, maximum one per eligible booking. After no-show Complete is disabled; cancellation/admin handling closes the booking without erasing the strike.

## Implemented versus not implemented
Implemented in-memory: roles, discovery, profiles, booking lifecycle/timeline, overlap simulation, reviews, moderation, issues, strikes, notifications, provider management/verification, and admin screens. Not implemented: Supabase Auth, SQL migrations, RLS, Storage, remote repositories, or real exclusion constraints.

Optional Recommended sorting and Expired are off. Online payments, maps, chat, push/email, quotations, customer web, and iOS are out of scope.
