# Homease Repository Rules

## Sources of truth
Read `docs/PROJECT_CONTEXT.md`, `docs/proposal.pdf` (when present), and `docs/frontend-blueprint.html` (from the review package) before scope changes. Confirmed decisions supersede earlier working questions, never scope exclusions.

## Current architecture
- One Flutter project: `lib/main_mobile.dart` (Customer/Provider), `lib/main_admin.dart` (Admin Web), and `lib/main.dart` (mobile convenience).
- Riverpod state management. UI uses `MockRepository` for the current front-end prototype.
- Keep backend calls behind repositories; later Supabase repositories replace mocks without rebuilding screens.

## Non-negotiable rules
- Five booking statuses only: Pending, Accepted, Rejected, Completed, Cancelled.
- Status changes append one timeline record; cancellation requires a reason.
- Agreed price and duration are snapshots. Only Accepted bookings occupy conflict ranges.
- Overlap protection must ultimately use a PostgreSQL exclusion constraint.
- Provider full address/phone access exists only while booking is Accepted.
- Only verified providers appear publicly. Verification approval commits only after document deletion is confirmed.
- One review per own Completed booking; hidden reviews do not affect public lists/averages.
- No-show is a separate strike flag (maximum one per booking); after no-show, Complete is disabled.
- Admins never arbitrarily rewrite booking statuses.

## Scope exclusions and quality
Never silently add online payments, maps, chat, AI matching, push/email, quotations, customer web, iOS, working-hour calendars, or promotions. Recommended and Expired are optional and off.
Run `dart format`, `flutter analyze`, and `flutter test` after changes. Never commit `.env`, service-role keys, identity documents, or real PII.
