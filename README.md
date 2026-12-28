# Homease — Front-End Prototype & UML Use Cases

FYP front-end deliverable for **Homease** (CSSE4183, students Saif Haider Khan and Talha Rehan).
This branch (`feature/frontend-usecase-blueprint`) contains the UML use case diagrams and a tested Flutter prototype. `main` is unchanged.

## What is included on this branch

- **Canonical Flutter prototype:** `lib/homease_app.dart` (Material 3, Riverpod, mock in-memory repository).
  - `lib/main.dart` / `lib/main_mobile.dart` — mobile app (guest discovery, login gate, provider profile, booking request, customer/provider booking transitions, contact privacy, reviews, no-show flag).
  - `lib/main_admin.dart` — separate admin portal entry (admin login, overview, verification review with mandatory document-deletion confirmation, read-only booking records).
  - Files under `lib/core`, `lib/data`, `lib/mobile`, `lib/admin`, `lib/widgets` on this branch are comment-only placeholders superseded by `lib/homease_app.dart`. The complete modular multi-file project (11 passing tests, 4 UML PNG/SVG exports, screenshots, proposal and blueprint documents) is distributed as the companion review ZIP.
- **UML use case sources (PlantUML):** `docs/use-cases/*.puml`
  - `homease-system-overview.puml`, `customer-use-cases.puml`, `provider-use-cases.puml`, `admin-use-cases.puml`
  - Render with `bash docs/use-cases/render-diagrams.sh` (uses `java -Djava.awt.headless=true -jar plantuml.jar`).
- **Context for AI coding agents (e.g. Grok Build):** `AGENTS.md` and `docs/PROJECT_CONTEXT.md`.

## Run and verify

```bash
flutter pub get
flutter analyze
flutter test
flutter run -t lib/main_mobile.dart -d chrome
flutter run -t lib/main_admin.dart -d chrome
```

## Scope notes

- Uses **mock in-memory data only** — Supabase Auth/PostgreSQL/Storage/RLS are not wired up yet.
- Five booking statuses only: Pending, Accepted, Rejected, Completed, Cancelled. No-show is a separate flag, never a status.
- Only Accepted bookings block overlapping time ranges for the same provider.
- Provider sees customer address/phone only while a booking is Accepted.
- Cancellation requires a non-empty reason. Reviews require own Completed booking, one per booking.
- Verification approval/rejection requires confirmed deletion of the identity document.
- Never commit `service_role` keys, `.env`, real identity documents, or real customer PII.
