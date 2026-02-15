# In and Out: 20-Minute Adventure

## Project Overview
This is a Flutter app based on the Rick and Morty API.  
It displays a list of characters, supports favorites, sorting on the favorites page, theme switching (light/dark/system), and app localization (English/Russian).  
State management is implemented with `provider`, dependency injection with `get_it` + `injectable`, local storage with `sqflite` and `shared_preferences`.

## Build and Run
1. Open the project directory:
```bash
cd in_and_out_20_min_adventure
```

2. Install dependencies:
```bash
flutter pub get
```

3. Generate source files (DI and JSON serialization):
```bash
dart run build_runner build --delete-conflicting-outputs
```

4. Generate localization files (if ARB files changed):
```bash
flutter gen-l10n
```

5. Run the app:
```bash
flutter run
```

## Flutter and Dependency Versions

### Flutter SDK
- Flutter: `3.38.2` (stable)
- Dart: `3.10.0`
- DevTools: `2.51.1`

### Main Dependencies (`pubspec.yaml`)
- `dio: ^5.0.0`
- `json_annotation: ^4.10.0`
- `sqflite: ^2.0.0+4`
- `shared_preferences: ^2.5.3`
- `get_it: ^8.0.3`
- `injectable: ^2.3.2`
- `provider: ^6.1.5+1`
- `cupertino_icons: ^1.0.8`

### Dev Dependencies
- `build_runner: ^2.4.13`
- `injectable_generator: ^2.6.2`
- `json_serializable: ^6.8.0`
- `flutter_lints: ^6.0.0`
