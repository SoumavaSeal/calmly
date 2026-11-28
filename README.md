# Calmly

A calm, minimal Flutter app for planning tasks and projects. Calmly combines a
daily-priorities home screen, task management, and a day/week/month calendar
with local SQLite storage — no account or network connection required.

> **Status:** early-stage app. Core task and project flows work and are
> persisted locally; several tabs are still placeholders. See
> [Current status](#current-status).

## Features

- **Calm Material 3 design** — warm `#F5F4F0` background, white surfaces,
  rounded cards, Inter typography from Google Fonts, and `heroicons` icons.
  Light theme is active; dark-theme tokens are also defined in `lib/UI/themes.dart`.
- **Home / today**
  - Greeting and formatted current date.
  - "Priorities for today" card showing tasks due today, with a live to-do count.
  - Check tasks off directly from the list; completed titles are struck through.
  - Tap a task to open a quick-details bottom sheet.
  - Empty state for days with no tasks, plus a floating action button to add one.
- **New task flow**
  - Name, due date (Today / Tomorrow / custom date picker), time picker, and
    duration presets (15m / 30m / 45m / custom).
  - Low / Medium / High priority selection.
  - Project picker with colour swatches and favourites, plus a shortcut to
    create a new project from the same flow.
  - Validation for missing titles and confirmation via a snackbar before saving.
- **Projects**
  - Create projects with a name, colour, and "Add to Favourites" flag.
  - Project records are stored in SQLite with soft deletes (`deleted_at`)
    and seeded with an `Inbox` project on first launch.
- **Tasks & calendar**
  - Task list screen with Today / Upcoming / Overdue view tabs (UI in progress).
  - Calendar screen with Day, Week, and Month views, previous/next navigation,
    and contextual titles/subtitles such as "Week 12 2026".
- **Local persistence** — tasks and projects are saved in a single `calmly.db`
  SQLite database on the device. Tasks support create, read, update, and delete;
  projects support create, read, update, and soft delete. State is exposed to
  the UI with `provider` `ChangeNotifier`s that track `isLoading` and `error`.

## Tech stack and dependencies

| Dependency | Purpose |
| --- | --- |
| Flutter / Dart | SDK `^3.11.5`; Flutter stable 3.41.x |
| `provider` (`^6.1.5+1`) | State management (`ChangeNotifier`, `MultiProvider`, `Consumer`) |
| `sqflite` (`^2.4.2+1`) | Local SQLite database (`calmly.db`) |
| `path` (`^1.9.1`) | Building the platform-specific database path |
| `google_fonts` (`^8.2.1`) | Inter typography |
| `heroicons` (`^0.11.0`) | Navigation and action icons |
| `intl` (`^0.20.3`) | Date and time formatting |
| `cupertino_icons` (`^1.0.8`) | Cupertino icon assets |
| `flutter_native_splash` (`^2.4.7`) | Native splash screens (configured in `flutter_native_splash.yaml`) |
| `flutter_lints` (`^6.0.0`, dev) | Recommended static-analysis rules |
| `flutter_test` (dev) | Widget/unit tests |

Platform runner folders for Android, iOS, Linux, macOS, Windows, and Web are
included; Android is the primary target.

## Build instructions

### Prerequisites

The repository ships a [`flake.nix`](flake.nix) that provides Flutter 3.41,
JDK 17, and the Android SDK (API 35/36, build tools 35.0.0/36.0.0, emulator,
and NDK). With Nix installed:

```bash
nix develop          # enters the dev shell and configures Flutter's Android SDK
flutter pub get      # install dependencies
```

Without Nix, install manually:

- Flutter stable 3.41.x with Dart `^3.11.5`
- JDK 17
- Android SDK platform 35/36 and build tools 35.0.0/36.0.0 for Android builds
- Xcode/CocoaPods for iOS, or a desktop toolchain for Linux/macOS/Windows

### Run

```bash
flutter run              # run on the selected device
flutter run -d android   # run on a connected Android device/emulator
flutter run -d linux     # run the Linux desktop build
```

### Build release artifacts

```bash
flutter build apk --release           # Android APK
flutter build appbundle --release     # Android App Bundle
flutter build ios --release           # iOS (requires macOS/Xcode)
flutter build linux --release
flutter build web --release
```

### Verify and maintain

```bash
flutter analyze          # static analysis
flutter test             # run tests
dart format .            # format Dart sources
flutter clean            # clear build artifacts, then re-run flutter pub get
```

After changing splash-screen assets or colours, regenerate the native splash
screens:

```bash
dart run flutter_native_splash:create
```

## Project structure

```
lib/
├── main.dart                  # App entry point and MultiProvider wiring
├── UI/
│   ├── themes.dart            # Colours, text styles, light/dark ThemeData
│   ├── pages/                 # main, home, task, calendar, new_task, new_project
│   └── widgets/               # Reusable controls, pickers, calendar views
└── data/
    ├── database/db.dart       # Db singleton, schema, seed data
    ├── models/                # Task, Project, User data classes
    ├── repositories/          # SQL queries for tasks and projects
    └── providers/             # ChangeNotifier state holders
```

### Data flow

```
Db (SQLite) → Repository → Provider (ChangeNotifier) → UI (Consumer / context.read)
```

All database access goes through the `Db` singleton's `database` getter.
Timestamps are stored as integer milliseconds since epoch, task time is stored
as minutes since midnight, and project deletion is a soft delete via
`deleted_at`. Dependencies are wired manually in `lib/main.dart`.

## Current status

- The Home, New Task, New Project, and Calendar screens are implemented.
- Tasks are persisted in SQLite (the Tasks tab's filter tabs are UI scaffolding).
- The **Habits** and **Journal** bottom-nav tabs are placeholders.
- The generated `test/widget_test.dart` still contains the default Flutter
  counter test and does not match the current app; `test/quick_task_details_test.dart`
  covers a current widget.
- The database is at schema version 1 and has no migration path yet; after a
  schema change, bump the version and add an `onUpgrade` migration in
  `lib/data/database/db.dart` (or clear app data during development).

## Assets

Branding and splash images live in `assets/` (`logo.png`, `logo_light.png`,
`branding_light.png`) and are declared in `pubspec.yaml`.
