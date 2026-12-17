# Locked In: App Blocker & Focus App

**An app blocker and focus app for iOS & Android — built with Flutter and Riverpod, with native iOS Screen Time shielding, Stripe payments, and Firebase.**

<p>
  <img src="https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter" />
  <img src="https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart" />
  <img src="https://img.shields.io/badge/Riverpod-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Riverpod" />
  <img src="https://img.shields.io/badge/iOS-000000?style=for-the-badge&logo=ios&logoColor=white" alt="iOS" />
  <img src="https://img.shields.io/badge/Android-3DDC84?style=for-the-badge&logo=android&logoColor=white" alt="Android" />
  <img src="https://img.shields.io/badge/License-MIT-green?style=for-the-badge" alt="MIT License" />
</p>

## Overview

Locked In helps users take control of their focus by blocking distracting apps during focus sessions. It is built with a modern, maintainable Flutter architecture — Riverpod for state management, go_router for navigation, dependency injection with get_it/injectable, and code generation with freezed — and goes beyond the Dart layer with native iOS Screen Time shielding.

## Screenshots

<p align="center">
  <img src="docs/screenshots/app-store-ss-1.jpg" width="16%" alt="Locked In — Smart Accountability for Modern Focus" />
  <img src="docs/screenshots/app-store-ss-2.jpg" width="16%" alt="Locked In — Effortless Control Over Screen Time" />
  <img src="docs/screenshots/app-store-ss-3.jpg" width="16%" alt="Locked In — Complete Customization of Your Blocklist" />
  <img src="docs/screenshots/app-store-ss-4.jpg" width="16%" alt="Locked In — Trusted Contacts accountability" />
  <img src="docs/screenshots/app-store-ss-5.jpg" width="16%" alt="Locked In — Focus Shield locked app screen" />
  <img src="docs/screenshots/app-store-ss-6.jpg" width="16%" alt="Locked In — Emergency Unlock request" />
</p>

## Key Features

- **App blocking & focus sessions** — lock distracting apps, track today's locked time, and watch screen time drop day over day
- **Custom blocklist** — pick exactly which apps to restrict (social, entertainment, communication, …)
- **Native iOS Screen Time integration** — ShieldConfig and ShieldMonitor extensions for system-level app shielding, with a strict focus-shield screen and unlock countdown
- **Trusted contacts & accountability** — manage accountability partners who keep you honest
- **Emergency unlock requests** — request temporary access from a trusted contact with a reason (urgent call, important work task, personal emergency)
- **Stripe payments** — subscription/payment flows for premium focus features
- **Smart notifications** — Firebase Cloud Messaging plus timezone-aware scheduled local notifications
- **Offline-first data** — Hive local storage with secure storage for sensitive values
- **Robust networking** — Dio with typed error handling (fpdart), environment config, and structured logging

## Tech Stack

| Area | Technology |
| :--- | :--- |
| Framework | Flutter (Dart) |
| State management | Riverpod (`flutter_riverpod`) |
| Navigation | go_router |
| Dependency injection | get_it + injectable (code-generated) |
| Models & codegen | freezed, json_serializable, build_runner |
| Networking | Dio, pretty_dio_logger |
| Local storage | Hive, flutter_secure_storage, SharedPreferences |
| Backend services | Firebase Core, Firebase Cloud Messaging |
| Payments | Stripe |
| Native iOS | Screen Time shielding (ShieldConfig / ShieldMonitor extensions) |
| UI | Responsive layouts (ScreenUtil), cached network images, PIN code fields |

## Architecture

```
lib/
  core/       Infrastructure: networking, storage, DI setup, utilities
  features/   Feature modules, each with its own presentation & logic layers
  shared/     Shared widgets, models, and helpers used across features
ios/
  ShieldConfig/     Screen Time shield configuration extension
  ShieldMonitor/    Screen Time monitoring extension
```

The codebase follows a feature-first structure with dependency injection and code generation, keeping business logic testable and UI code declarative.

## Getting Started

### Prerequisites

- Flutter SDK (stable channel) and Dart
- Xcode (for iOS) / Android Studio (for Android)
- A Firebase project configured for the app
- A physical iOS device for Screen Time shielding (not available in the simulator)

### Setup

```bash
git clone https://github.com/erfanworks/locked-in-riverpod.git
cd locked-in-riverpod
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

> The `build_runner` step generates the freezed models, JSON serializers, and injectable DI registrations the app depends on.

### Platform notes

- iOS Screen Time shielding requires the Family Controls entitlement and a real device.
- Copy `.env.example` to `.env` (if present) and fill in your own keys before running — never commit real secrets.

## License

This project is licensed under the MIT License — see [LICENSE](LICENSE) for details.

## Developer

Built by [Md. Erfan Hasnat](https://github.com/erfanworks) — Flutter Developer specializing in native-heavy iOS/Android apps.
Portfolio: https://shawon-flutter.vercel.app · LinkedIn: https://www.linkedin.com/in/erfan-hasnat-shawon-6471b238a
