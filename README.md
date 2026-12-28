# Homease — Front-End & UML Use Case Blueprint

Homease is a CSSE4183 Final Year Project connecting customers with admin-verified household service providers. This branch contains the **Dart front-end prototype, tests, and UML PlantUML sources**.

> **Stage:** Front-end prototype with in-memory mock repositories. Supabase Auth, SQL migrations, RLS, Storage policies, and remote repositories are not implemented.

## Important package note

Because the GitHub upload connector used here is text-only, this branch contains text source files while the **complete review ZIP** contains platform scaffolding (`android/`), rendered diagram SVG/PNG exports, proposal PDF, blueprint HTML, and screenshots.

To run the branch directly, regenerate local platform scaffolding without overwriting your `lib/`, `test/`, or `pubspec.yaml` (restore `flutter_riverpod` in `pubspec.yaml` if it is regenerated):

```bash
flutter create --project-name homease --platforms=android,web .
flutter pub get
flutter analyze
flutter test
```

Or extract the full review ZIP and run immediately.

## Run targets

```bash
flutter run -t lib/main_mobile.dart
flutter run -t lib/main_admin.dart -d chrome
flutter build web -t lib/main_mobile.dart
flutter build web -t lib/main_admin.dart
```

## UML sources (`docs/use-cases/`)

Four files: system overview, customer, service provider, and administrator. They use actors, a system boundary, and include/extend relationships—not screens, tables, or statuses as use cases. Render locally:

```bash
PLANTUML_JAR=/path/to/plantuml.jar bash docs/use-cases/render-diagrams.sh
```

The review ZIP contains validated SVG and PNG files.

## Prototype coverage

Public verified-only discovery, filters/sorting, separate login and registration, booking snapshots, timeline, five statuses, overlap error, Accepted-only contact data, reviews and moderation, issues, notifications, provider offerings/profile/verification/no-show, and admin dashboard/verification/categories/users/bookings/reviews/issues screens.

## Verification

Verified locally with Flutter 3.50.4 / Dart 3.14.4: `flutter analyze` passed with no issues, all 11 tests passed, and mobile and admin web builds succeeded.

See `AGENTS.md` and `docs/PROJECT_CONTEXT.md` for rules and future Supabase boundaries. Never commit `service_role` keys or real identity documents.
