# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a Flutter application - a standard Flutter project created with the Flutter SDK template. The project uses Material Design and is configured for cross-platform development (iOS and Android).

## Development Commands

### Running the Application
```bash
# Run the app in debug mode
flutter run

# Run on specific device
flutter run -d <device_id>

# Run with hot reload enabled (default in debug mode)
flutter run --hot
```

### Building
```bash
# Build APK for Android
flutter build apk

# Build release APK
flutter build apk --release

# Build iOS (requires macOS)
flutter build ios

# Build for release
flutter build ios --release
```

### Testing
```bash
# Run all tests
flutter test

# Run a specific test file
flutter test test/widget_test.dart

# Run tests with coverage
flutter test --coverage
```

### Code Quality
```bash
# Analyze code for issues
flutter analyze

# Format code
flutter format lib/

# Format a specific file
flutter format lib/main.dart
```

### Dependencies
```bash
# Get dependencies
flutter pub get

# Upgrade dependencies
flutter pub upgrade

# Check for outdated packages
flutter pub outdated
```

## Project Structure

- `lib/` - Main application code
  - `main.dart` - Application entry point containing MyApp (root widget) and MyHomePage (stateful demo page)
- `test/` - Test files
  - `widget_test.dart` - Widget tests
- `android/` - Android-specific code and configuration
- `ios/` - iOS-specific code and configuration
- `pubspec.yaml` - Project dependencies and configuration
- `analysis_options.yaml` - Dart analyzer configuration using flutter_lints

## Code Architecture

The project follows standard Flutter conventions:

- Uses Material Design widgets
- Entry point is `main()` function in `lib/main.dart` which calls `runApp()`
- The app uses a stateless `MyApp` widget that returns a `MaterialApp`
- Main UI is a `MyHomePage` stateful widget demonstrating basic state management with `setState()`
- Theme configuration uses `ColorScheme.fromSeed()` with Material 3 design

## Development Environment

- Dart SDK: ^3.7.2
- Flutter SDK required
- Uses `flutter_lints: ^5.0.0` for code quality
- Cupertino Icons included for iOS-style icons

## Hot Reload

Flutter supports hot reload for rapid development:
- Save files or press 'r' in terminal to hot reload
- Press 'R' for hot restart (resets state)
- Changes to `main()`, global variables, or static fields require hot restart
