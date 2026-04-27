# Best App

`Best App` is an early Flutter project I built to explore mobile product design, Firebase authentication, and multi-screen navigation.

It combines authentication flows, a calendar/schedule experience, a QR scanner, and profile/settings screens in a single prototype. I am keeping it here as a portfolio project to show how I approached app structure, UI flows, and Firebase integration at the time.

## Project Overview

This app includes:

- Email/password sign up and sign in with Firebase Authentication
- Google sign-in flow
- Firestore user creation on registration
- Multi-screen navigation with custom route transitions
- Bottom navigation structure for public/private areas
- Calendar and event scheduling UI using `table_calendar`
- QR code scanning flow
- Profile/settings screen with theme toggle ideas

## Screenshots

<p align="center">
  <img src="pages/best1.png" alt="Best App screenshot 1" width="30%" />
  <img src="pages/best2.png" alt="Best App screenshot 2" width="30%" />
  <img src="pages/best3.png" alt="Best App screenshot 3" width="30%" />
</p>

## Tech Stack

- Flutter
- Dart
- Firebase Auth
- Cloud Firestore
- Google Sign-In
- `table_calendar`
- `qr_code_scanner`

## Notes

This repository represents an older project and is being published mainly as a portfolio sample.

Some screens are more complete than others, and parts of the app are clearly in prototype stage. I prefer to keep that visible rather than rewrite the project completely, because it reflects the work as it was originally built.

The Firebase setup in this repository should be treated as historical project configuration. If you want to run the app today, it is safer to create your own Firebase project and regenerate the FlutterFire configuration.

## Running Locally

1. Install Flutter.
2. Run `flutter pub get`.
3. Configure Firebase for your own environment if you want to run authentication and Firestore features.
4. Start the app with `flutter run`.

## Repository Purpose

This repo is part of my CV/portfolio and documents:

- My early work with Flutter app architecture
- Authentication and database integration with Firebase
- UI experimentation across onboarding, navigation, profile, QR, and scheduling flows
