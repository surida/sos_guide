# AGENTS.md - SOS Guide

## Project Overview
Flutter/Dart emergency response guide app. Offline-first design for accessing critical emergency procedures (CPR, fire, earthquake) without network.

**Stack:** Flutter 3.10.4+, Dart 3.0+, Provider, Material Design 3

---

## Commands

```bash
flutter pub get              # Install dependencies
flutter run                  # Run app
flutter run -d <device_id>   # Run on specific device
flutter analyze              # Static analysis (MUST pass before commits)
flutter test                 # Run ALL tests
flutter test test/widget_test.dart           # Run SINGLE test file
flutter test --name "test name"              # Run test by name
flutter build ios --release --no-codesign    # Build iOS
flutter build apk --release                  # Build Android
```

---

## Project Structure

```
lib/
├── main.dart          # Entry point, routing
├── models/            # Data classes (@immutable, JSON serialization)
├── providers/         # State management (ChangeNotifier + Provider)
├── screens/           # Full-page widgets (contain Scaffold)
├── widgets/           # Reusable UI components
└── utils/
    ├── constants.dart # AppColors, AppSizes, AppStrings
    └── theme.dart     # ThemeData configuration
assets/data/content.json   # Offline guide data
```

---

## Code Style

### Naming
| Element | Convention | Example |
|---------|------------|---------|
| Classes | UpperCamelCase | `EmergencyCallButton` |
| Variables/Methods | lowerCamelCase | `startTimer`, `_currentCount` |
| Files | snake_case | `emergency_call_button.dart` |
| Private members | prefix `_` | `_isLoading` |

### Import Order
```dart
import 'dart:async';                    // 1. Dart SDK
import 'package:flutter/material.dart'; // 2. Flutter
import 'package:provider/provider.dart';// 3. External packages
import '../models/models.dart';         // 4. Project (relative)
```

### Widget Pattern
```dart
class MyWidget extends StatelessWidget {
  const MyWidget({super.key, required this.title});  // super.key pattern
  final String title;

  @override
  Widget build(BuildContext context) => Container();
}
```

### Constants (use abstract final class)
```dart
abstract final class AppColors {
  static const Color alertRed = Color(0xFFFF3B30);
}
```

### Data Models
```dart
@immutable
class Situation {
  final String id;
  const Situation({required this.id});
  factory Situation.fromJson(Map<String, dynamic> json) =>
      Situation(id: json['id'] as String);
}
```

### Provider Pattern
```dart
class DataProvider extends ChangeNotifier {
  bool _isLoading = true;
  bool get isLoading => _isLoading;

  Future<void> loadContent() async {
    _isLoading = true;
    notifyListeners();
    try { /* load */ } catch (e) { /* handle */ }
    finally { _isLoading = false; notifyListeners(); }
  }
}
```

---

## Critical Rules

### MUST DO
- **Offline-First**: All logic works without network. Data from `assets/data/content.json`
- **Crash-Safe**: Handle ALL exceptions. App crash during emergency = life-threatening
- **Use constants**: Never hardcode colors/sizes/strings. Use `AppColors`, `AppSizes`, `AppStrings`
- **Prefer StatelessWidget**: Use StatefulWidget only when local state is needed
- **Clean dispose()**: Cancel timers, streams, controllers
- **Check context.mounted**: Before async operations using BuildContext

### MUST NOT DO
- **No network calls**: Offline-first app
- **No hardcoded values**: Use `utils/constants.dart`
- **No print()**: Use `if (kDebugMode) print()`
- **No empty catch blocks**: Always handle or log errors

---

## Error Handling Pattern

```dart
Future<void> _callNumber(BuildContext context, String number) async {
  try {
    final Uri phoneUri = Uri(scheme: 'tel', path: number);
    if (await canLaunchUrl(phoneUri)) {
      await launchUrl(phoneUri);
    } else {
      if (context.mounted) _showErrorSnackBar(context, 'Cannot open phone');
    }
  } catch (e) {
    if (context.mounted) _showErrorSnackBar(context, 'Error: $e');
  }
}
```

---

## Situational Theme Colors

| Situation | Color | Hex |
|-----------|-------|-----|
| CPR | Vital Red | `#FF3B30` |
| Choking | Airway Blue | `#007AFF` |
| Bleeding | Alert Crimson | `#D70015` |
| Burns | Caution Orange | `#FF9500` |
| Fire | Flame Orange | `#FF453A` |
| Earthquake | Safety Green | `#30D158` |

---

## Routing

```dart
'/'          -> HomeScreen
'/guide'     -> GuideScreen (requires Situation argument)
'/cpr_guide' -> CprGuideScreen
'/settings'  -> SettingsScreen

// Usage
Navigator.pushNamed(context, '/guide', arguments: situation);
```

---

## Quick Reference

| Task | Command |
|------|---------|
| Install | `flutter pub get` |
| Run | `flutter run` |
| Lint | `flutter analyze` |
| Test all | `flutter test` |
| Test single | `flutter test test/<file>_test.dart` |
| Build iOS | `flutter build ios --release --no-codesign` |
| Build Android | `flutter build apk --release` |
