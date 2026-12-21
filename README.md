# app

easy wash delivery

## Environments

The Android app has two product flavors:

- `development` (test environment): `http://92.205.130.158:5052/api/`
- `production`: `https://apis.ghaseelsahl.com/api/`

Run a debug flavor:

```powershell
flutter run --flavor development
flutter run --flavor production
```

Build a release APK:

```powershell
flutter build apk --release --flavor development
flutter build apk --release --flavor production
```

VS Code launch configurations are available for both flavors in debug and
release modes. Login verification images are uploaded to the test image server
for both flavors by product requirement.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
