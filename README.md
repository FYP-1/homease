# Homease — Front-End & UML Use Case Blueprint

Homease is a CSSE4183 Final Year Project connecting customers with admin-verified household service providers. This branch contains **four UML use case sources and a tested Flutter front-end prototype** using replaceable in-memory mock repositories.

> **Stage:** Front-end prototype and UML complete. Supabase Auth, PostgreSQL migrations, RLS, Storage policies, and remote repositories are not implemented yet.

## Run the prototype

```bash
# Mobile (Customer / Provider)
flutter run -t lib/main_mobile.dart
# Convenience default (mobile)
flutter run
# Admin on desktop Chrome
flutter run -t lib/main_admin.dart -d chrome

# Verify
flutter pub get
dart format --output=none --set-exit-if-changed lib test
flutter analyze
flutter test
```

## UML diagrams (`docs/use-cases/`)

- `homease-system-overview.puml`
- `customer-use-cases.puml`
- `provider-use-cases.puml`
- `admin-use-cases.puml`

They model actors and use cases—not screens, tables, or booking state machines. Optional Recommended sorting and automatic Expired are excluded. Render SVG/PNG locally with:

```bash
PLANTUML_JAR=/path/to/plantuml.jar bash docs/use-cases/render-diagrams.sh
```

The complete review ZIP supplied with this work includes validated SVG/PNG exports, the proposal PDF, the full approved blueprint HTML, and rendered screenshots.

## Prototype coverage

- Public verified-only discovery, category/area filters, price/rating sort, profiles, and reviews
- Separate login and registration screens; Customer/Provider role choice
- Booking request with saved price/duration, history, timeline, and cancellation reason
- In-memory overlap conflict on Accept, terminal rules, and contact fields visible only during Accepted
- Reviews after completion (one per booking), moderation and average updates
- Issues, recipient-scoped notifications, and no-show strikes separate from status
- Provider offerings Add/Edit, profile/areas, and verification states
- Admin login, dashboard with two demo charts, verification queue, categories, users/suspensions, read-only booking monitoring, review hiding, and issue resolution with note

## Verification performed

Verified with Flutter 3.50.4 / Dart 3.14.4:
- `flutter analyze` — no issues found
- `flutter test` — all 11 tests passed
- Mobile and admin `flutter build web` — both succeeded
- PlantUML `-checkonly` and SVG/PNG rendering — succeeded

## Later Supabase integration

Keep screens wired to repository interfaces. Add migrations, RLS, Storage policies, and controlled RPCs before replacing mock methods. Status transitions must atomically write history and notifications. Overlap prevention must use a database exclusion constraint. Never ship `service_role` keys in Flutter or Git.

See `AGENTS.md` and `docs/PROJECT_CONTEXT.md` for exact rules and implemented/mock boundaries.
