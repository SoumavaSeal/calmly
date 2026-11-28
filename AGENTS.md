# AGENTS.md

Guidance for coding agents working in this repository.

## Project overview

**Calmly** is a Flutter mobile app for personal task/project management with a calm, minimal UI. The app is still early-stage: the Home tab is implemented, the other bottom-nav tabs are placeholders, and tasks are not yet persisted (projects are).

- Framework: Flutter (Dart SDK `^3.11.5`, Flutter stable 3.41.x)
- State management: `provider` (`ChangeNotifier`)
- Local storage: `sqflite` (SQLite, database `calmly.db`)
- Styling: Material 3, `google_fonts` (Inter), icons from `heroicons`
- Platforms: Android, iOS, Linux, macOS, Windows, Web (Android is the primary target)

## Environment and commands

The dev environment is defined in `flake.nix` (Flutter, JDK 17, Android SDK).

```bash
nix develop          # enter dev shell; sets ANDROID_HOME and flutter config
flutter pub get      # install dependencies
flutter analyze      # static analysis (uses flutter_lints)
flutter test         # run tests
dart format .        # format code
flutter run          # run on the selected device
flutter run -d linux # or -d android
```

Run `flutter analyze` and `flutter test` before considering a change complete. Note that `test/widget_test.dart` is still the generated counter test and does not match the app; it will fail if the app structure changes.

## Architecture

Code lives under `lib/` and is split by layer:

```
lib/
  main.dart                      # App entry, DI via MultiProvider (Db -> Repository -> Provider)
  data/
    database/db.dart             # Db singleton, opens SQLite, schema, seeds initial data
    models/                      # Plain data classes (project.dart, user.dart)
    repositories/                # SQL data access (project_repository.dart)
    providers/                   # ChangeNotifier state holders (project_provider.dart)
  UI/
    themes.dart                  # Themes: colors + static TextStyle, light/dark ThemeData
    pages/                       # Screens (main_page, home_page, new_task, new_project)
    widgets/                     # Reusable widgets (custom_textfield)
```

Data flow: `Db` -> `ProjectRepository` -> `ProjectProvider` (notifies widgets) -> `UI/`.

- Dependencies are wired manually in `main.dart`; there is no service locator/generated DI.
- Providers are accessed with `context.read<T>()` / `Consumer<T>`.
- SQLite access always goes through the `Db` singleton's `database` getter; never open the DB elsewhere.
- Persisted timestamps are `int` milliseconds since epoch.
- Soft deletes use the nullable `deleted_at` column.

## Conventions

- Use `Themes` static colors/text styles (`Themes.body`, `Themes.itemTitle`, ...) instead of ad-hoc `TextStyle`s. Follow the existing light-theme design language (background `#F5F4F0`, white surfaces, `deepBlue` accent, 20px rounded cards).
- New screens go in `lib/UI/pages/`, reusable pieces in `lib/UI/widgets/`; private helper widgets stay in the same file with a leading `_`.
- Keep the repository/provider split when adding data: model -> repository method -> provider method -> UI. Providers expose read-only getters and `loadAll()`-style methods, and store `isLoading` / `error` state.
- Models are immutable with a `copyWith`; maps use `snake_case` keys and `fromMap` / `toMap` / `toMapInsert` factories/methods.
- Imports use absolute `package:calmly/...` paths (note the capital `UI` directory).
- Format with `dart format`; keep the default `flutter_lints` rules passing.

## Known issues / gotchas

- `Project.fromMap` reads `color_hex_code`, but the DB column created in `Db` is `color_id`. Reading projects from SQLite will throw until this is fixed; keep both in sync.
- `ProjectProvider.addProject` builds the new project's `id` only in its local list after insert; DB is the source of truth for the generated id.
- `User` model exists but is not tied to any table or provider yet.
- Schema changes require a DB version bump plus an `onUpgrade` migration in `db.dart`; there is currently no migration path (version 1 only).
- `build/`, `.dart_tool/`, and generated platform folders are build artifacts; do not edit them by hand.
- The repository is not currently initialized as a git repo, so there is no version-control history to consult.
