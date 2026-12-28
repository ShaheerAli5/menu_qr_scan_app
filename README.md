# 3D Menu — QR Restaurant Ordering Demo

A Flutter restaurant-menu application combining scanned QR menu IDs, Firebase data and a 3D product viewer.

## Features

- Restaurant and menu browsing with food details
- QR scanner with menu-item lookup and error handling
- 3D viewer for supported model assets
- Favorites, cart and order-history workflows
- Firebase authentication, Firestore and Storage configuration

## Technology stack

Flutter · Dart · Firebase Auth · Cloud Firestore · Firebase Storage · mobile_scanner · model_viewer_plus · Provider

## Getting started

### Prerequisites

- Flutter SDK and Dart compatible with [the project manifest](pubspec.yaml) (Dart constraint: `^3.11.5`).
- A supported device/emulator and the required platform development tools.
- Use an authorized Firebase project and follow the repository's [Setup Guide](SETUP_GUIDE.md) for authentication, Firestore collections, model assets and scanner/device requirements. Use a physical device when validating camera and 3D functionality.

### Run locally

```bash
git clone https://github.com/ShaheerAli5/menu_qr_scan_app.git
cd menu_qr_scan_app
flutter pub get
flutter run
```

### Development checks

```bash
flutter analyze
flutter test
```

## Code overview

- [`lib/features/`](lib/features/)
- [`lib/models/`](lib/models/)
- [`lib/services/`](lib/services/)
- [`SETUP_GUIDE.md`](SETUP_GUIDE.md)

## Project status

A restaurant-menu and ordering workflow demonstration. Validate backend rules, order processing and device permissions before deployment.

Setup commands are provided as a development guide; a build or live deployment has not been verified as part of this documentation update.
