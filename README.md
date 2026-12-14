# NavoTide

**NavoTide** is a Flutter application prototype for hyper-local flood monitoring and warning information in Navotas City. It brings river-level updates, flood-zone mapping, alerts, emergency hotlines, and resident account settings into a mobile-friendly interface.

> **Project status:** Prototype. River readings, sensor status, alerts, and account flows use simulated or local app data. A live backend, IoT sensor connection, and SMS delivery are not included.

## Features

- Sign-in and resident registration screens
- Dashboard with river-level and sensor-status information
- Hyper-local flood map with zones and sensor markers
- Tide and river-level forecast screen
- Recent alerts and notification indicators
- Emergency hotline information
- Settings for account details and app preferences
- Flutter web assets

## Screens

- **Sign in and Register** — Resident account entry and registration interfaces.
- **Dashboard** — River conditions, local alerts, map preview, and emergency contacts.
- **Map** — Flood zones, sensor locations, and node information.
- **Alerts** — Tide forecast and recent notifications.
- **Settings** — Account details, preferences, app information, and emergency help.

## Project structure

```text
.
├── assets/
│   └── navotide_logo.png
├── lib/
│   ├── main.dart
│   ├── models/
│   │   └── app_data.dart
│   ├── screens/
│   │   ├── alerts_screen.dart
│   │   ├── auth_screen.dart
│   │   ├── dashboard_screen.dart
│   │   ├── home_screen.dart
│   │   ├── map_screen.dart
│   │   └── settings_screen.dart
│   └── widgets/
│       ├── auth_widgets.dart
│       └── operations_widgets.dart
├── web/
│   ├── favicon.png
│   ├── index.html
│   └── manifest.json
├── pubspec.yaml
├── pubspec.lock
└── README.md
```

## Requirements

- Flutter SDK
- Dart SDK (included with Flutter)

Check your Flutter installation:

```bash
flutter doctor
```

## Setup

Clone the repository and install the dependencies:

```bash
git clone https://github.com/suimasei/navotide-flutter.git
cd navotide-flutter
flutter pub get
```

## Run the app

Run on a connected device or emulator:

```bash
flutter run
```

Run the web version in Chrome:

```bash
flutter run -d chrome
```

List available devices:

```bash
flutter devices
```

## Build

Create a release build for Android:

```bash
flutter build apk --release
```

Create a web build:

```bash
flutter build web
```

The generated web files will be in `build/web/`.

## Data and integrations

This prototype displays simulated/local app data. To use it as a live warning system, connect the app to appropriate services for:

- River and IoT sensor readings
- User authentication and account storage
- Push or SMS alert delivery
- Current flood-zone and emergency-contact information

## Security

Do not commit passwords, API keys, signing keys, or other private credentials to this public repository. Use secure configuration and backend services for production authentication and data access.

## License

No license has been specified for this project. All rights are reserved by the repository owner unless a license is added.
