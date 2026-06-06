# Atlas Company — Field Maintenance App

A Flutter mobile app built for **Atlas Company** to digitize on-site equipment
maintenance. Field technicians log in, look up service contracts, fill in a
multi-step maintenance report, capture customer/technician signatures on-device,
and submit a generated PDF report back to the company's CRM backend.

> **Portfolio notice.** This repository is published as a **showcase of my work**.
> It is a real client project, shared here for review only — see [LICENSE](LICENSE).
> All credentials and the production backend have been removed from source; the
> code will not connect to a live system without privately supplied configuration.

---

## Features

- **Authentication** — token-based login against a REST backend, with
  show/hide password and remembered credentials.
- **Contract search** — search the company's active maintenance contracts and
  drill into a specific client.
- **Multi-step maintenance report** — a guided flow covering:
  - report information (maintenance type, dates, technician/helpers),
  - a checklist of inspection items,
  - on-device **signature capture** for both the technician and the client.
- **PDF generation & sharing** — the submitted report produces a PDF that can be
  opened/shared via the device.
- **Image attachments** — attach photos from the camera or gallery.
- **Offline-friendly session** — login state and user profile cached locally so
  the app reopens to the right screen.
- **Localized UI** — Arabic/English content for an Arabic-speaking field team.

## Tech Stack

| Concern            | Choice                                             |
| ------------------ | -------------------------------------------------- |
| Framework          | Flutter (Dart 3, stable channel)                   |
| State management   | [`flutter_bloc`](https://pub.dev/packages/flutter_bloc) (Cubit) |
| Dependency injection | [`get_it`](https://pub.dev/packages/get_it) service locator |
| Local persistence  | [`shared_preferences`](https://pub.dev/packages/shared_preferences) |
| Networking         | [`http`](https://pub.dev/packages/http)            |
| Signatures         | [`signature`](https://pub.dev/packages/signature)  |
| Media              | [`image_picker`](https://pub.dev/packages/image_picker) |
| Deep links / files | [`url_launcher`](https://pub.dev/packages/url_launcher) |
| Typography         | [`google_fonts`](https://pub.dev/packages/google_fonts) |

## Architecture

The app follows a **feature-first** layout. Each feature is a self-contained
module pairing a Cubit (state) with its screen(s); cross-cutting concerns live in
`core/` and `shared/`.

```text
lib/
├── main.dart                 # App entry: DI bootstrap, theme, root widget
├── core/
│   ├── env.dart              # Build-time config (API base URL + token)
│   ├── locator.dart          # get_it service locator setup
│   └── shared_prefrence_repository.dart  # Typed wrapper over SharedPreferences
└── src/
    ├── models/               # Data models (Contract, User)
    ├── modules/              # Feature modules (Cubit + screens)
    │   ├── splash/
    │   ├── login/
    │   ├── home/
    │   ├── maintence_report/ # Multi-step report flow + steps/
    │   └── review_signature/
    └── shared/               # Reusable widgets, endpoints, styles
```

**State flow:** UI widgets read state from a feature `Cubit` via `BlocProvider`;
the Cubit performs the API call (with the injected auth token), maps the JSON
into a model, and emits states (`Loading` / `Success` / `Failure`) the UI reacts
to. Singletons (`SharedPreferences`, repositories) are resolved through the
`get_it` locator rather than passed down the tree.

## Getting Started

### Prerequisites

- Flutter SDK (Dart `>=3.0.0 <4.0.0`) — `flutter doctor` should pass.
- An Android or iOS toolchain (Android Studio / Xcode) or a connected device.

### 1. Install dependencies

```bash
flutter pub get
```

### 2. Supply the injected configuration

Secrets are **not** committed. The API base URL and auth token are injected at
build time via `--dart-define-from-file` and read in code through
[`lib/core/env.dart`](lib/core/env.dart).

Copy the template and fill in your real values:

```bash
cp dart_defines.example.json dart_defines.json
```

```jsonc
// dart_defines.json  (gitignored — never commit this)
{
  "API_BASE_URL": "https://your-backend.example.com/CRMapp",
  "API_TOKEN": "your-api-token-here"
}
```

### 3. Run

```bash
flutter run --dart-define-from-file=dart_defines.json
```

> Building? Pass the same flag, e.g.
> `flutter build apk --dart-define-from-file=dart_defines.json`.
>
> **VS Code:** a `.vscode/launch.json` is included that wires this flag into the
> debug/profile/release launch configs, so pressing **Run** just works once
> `dart_defines.json` exists.

If no values are injected, the app compiles and launches but API calls will not
authenticate (the token defaults to empty) — this is intentional, so the public
code never carries live credentials.

## License

This project is **proprietary and source-available for portfolio review only**.
You may view the code to evaluate the author's work; you may **not** copy, modify,
redistribute, or use it. See [LICENSE](LICENSE) for the full terms.
