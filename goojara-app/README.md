# YouCine TV — Mobile App

Flutter Android application for browsing movie and series metadata, trailers, credits, recommendations, genres, and people from TMDB. Runtime feature, watch, ads, and TMDB settings are fetched only from the public project raw GitHub config document.

## Tech Stack

- **Framework**: Flutter 3.x
- **Language**: Dart 3.x
- **Architecture**: Feature-based (data/domain/presentation)
- **State Management**: Riverpod
- **Target Platform**: Android

## Getting Started

1. Install Flutter SDK (3.x+):
   ```bash
   # See https://docs.flutter.dev/get-started/install
   flutter doctor
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Create environment file:
   ```bash
   cp .env.example .env
   ```

4. Run the app:
   ```bash
   flutter run
   ```

## Available Scripts

| Command | Description |
|---------|-------------|
| `flutter pub get` | Install dependencies |
| `flutter run` | Run on connected device/emulator |
| `flutter analyze` | Run static analysis |
| `dart format lib/` | Format all Dart source files |
| `flutter build apk --debug` | Build debug APK |
| `flutter build apk --release` | Build release APK |

## Project Structure

```
lib/
├── main.dart              # App entry point
├── app.dart               # MaterialApp configuration
├── core/                  # Shared infrastructure
│   ├── config/            # App configuration
│   ├── constants/         # App-wide constants
│   ├── errors/            # Error handling
│   ├── network/           # HTTP clients
│   ├── theme/             # Theme configuration
│   └── utils/             # Utility functions
├── features/              # Feature modules
│   ├── splash/            # Splash screen
│   ├── home/              # Home screen
│   ├── movies/            # Movie browsing
│   ├── tv/                # TV show browsing
│   ├── search/            # Search functionality
│   ├── details/           # Detail screens
│   ├── trailer/           # Trailer playback
│   ├── ads/               # Ad integration
│   └── settings/          # Settings screen
└── shared/                # Shared widgets
    └── widgets/           # Reusable widgets
```
