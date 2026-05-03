# 3D Menu QR Scan App - Setup Guide

This guide will help you set up and run the 3D Menu application.

## 1. Firebase Setup
1.  Go to the [Firebase Console](https://console.firebase.google.com/).
2.  Create a new project named `3D Menu App`.
3.  Enable **Authentication** and activate the **Email/Password** provider.
4.  Enable **Cloud Firestore** and create a database.
5.  Enable **Firebase Storage** (to host your .glb models).
6.  Run `flutterfire configure` to update your `firebase_options.dart`.

## 2. Firestore Structure
Create the following collections and sample documents:

### Collection: `restaurants`
- **Document ID:** `rest_01`
  - `name`: "Gourmet Pizza Hub"
  - `address`: "123 Food Street, New York"
  - `imageUrl`: "URL_TO_IMAGE"
  - `rating`: 4.5

### Collection: `menu_items`
- **Document ID:** `pizza_pepperoni_01` (Use this for your QR code content)
  - `name`: "Pepperoni Pizza"
  - `description`: "Classic pepperoni with mozzarella cheese and tomato sauce."
  - `price`: 14.99
  - `category`: "Pizza"
  - `restaurantId`: "rest_01"
  - `modelUrl`: "URL_TO_YOUR_GLB_FILE" (e.g., hosted on Firebase Storage)
  - `imageUrl`: "URL_TO_IMAGE"

## 3. QR Code Generation
Generate a QR code with the **Plain Text** value: `pizza_pepperoni_01`.

## 4. Local Setup
1.  Ensure you have Flutter installed.
2.  Run `flutter pub get`.
3.  For Android:
    - The `minSdkVersion` is set to `21` in `android/app/build.gradle.kts`.
    - Camera permissions are already added to `AndroidManifest.xml`.
4.  For iOS:
    - Add `NSCameraUsageDescription` to your `ios/Runner/Info.plist`.
5.  Run the app on a **physical device** (Scanner and 3D Viewer require physical hardware for best performance).

## 5. Technology Stack
- **State Management:** Provider (for simple, efficient state handling).
- **3D Rendering:** `model_viewer_plus` (Industry standard for GLB/GLTF in Flutter).
- **Scanner:** `mobile_scanner`.
- **Backend:** Firebase.
