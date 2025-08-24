# Flutter App with Firebase Phone Auth and GetX

## Setup

1. Clone this repository.
2. Install Flutter (latest stable version).
3. Install Android Studio and set up an emulator or use a physical device.

## Firebase Setup

1. Go to [Firebase Console](https://console.firebase.google.com/).
2. Create a new Firebase project.
3. Add Android app:
   - Use your package name (from `android/app/build.gradle`).
   - Download `google-services.json` and place it in `android/app/`.
4. Add Web app:
   - Copy the Firebase config and replace it in `web/index.html`.

## Installation

flutter pub get
flutter run

## Build APK

flutter build apk --release

Dependencies

## Main dependencies used in pubspec.yaml:

1. flutter

2. get

3. firebase_core

4. firebase_auth

## Test Phone Number and OTP

Phone Number: +912222222222
OTP: 222222
