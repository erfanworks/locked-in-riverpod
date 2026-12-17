# Locked In: App Blocker and Focus App

**An app blocker and focus app for iOS and Android. I built it with Flutter and Riverpod. It has native iOS Screen Time shielding, Stripe payments, and Firebase.**

<p>
  <img src="https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter" />
  <img src="https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart" />
  <img src="https://img.shields.io/badge/Riverpod-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Riverpod" />
  <img src="https://img.shields.io/badge/iOS-000000?style=for-the-badge&logo=ios&logoColor=white" alt="iOS" />
  <img src="https://img.shields.io/badge/Android-3DDC84?style=for-the-badge&logo=android&logoColor=white" alt="Android" />
  <img src="https://img.shields.io/badge/License-MIT-green?style=for-the-badge" alt="MIT License" />
</p>

## Overview

Locked In is my own project. It helps you block distracting apps while you focus. I built it with Riverpod for state management, go_router for navigation, get_it and injectable for dependency injection, and freezed for models. The iOS side uses native Screen Time shielding, so blocked apps stay blocked at the system level.

## Screenshots

<p align="center">
  <img src="docs/screenshots/app-store-ss-1.jpg" width="16%" alt="Locked In - Smart Accountability for Modern Focus" />
  <img src="docs/screenshots/app-store-ss-2.jpg" width="16%" alt="Locked In - Effortless Control Over Screen Time" />
  <img src="docs/screenshots/app-store-ss-3.jpg" width="16%" alt="Locked In - Complete Customization of Your Blocklist" />
  <img src="docs/screenshots/app-store-ss-4.jpg" width="16%" alt="Locked In - Trusted Contacts accountability" />
  <img src="docs/screenshots/app-store-ss-5.jpg" width="16%" alt="Locked In - Focus Shield locked app screen" />
  <img src="docs/screenshots/app-store-ss-6.jpg" width="16%" alt="Locked In - Emergency Unlock request" />
</p>

## Key Features

- **App blocking and focus sessions** - lock distracting apps, track today's locked time, and watch screen time drop day by day
- **Custom blocklist** - pick exactly which apps to restrict (social, entertainment, communication, …)
- **Native iOS Screen Time integration** - ShieldConfig and ShieldMonitor extensions for system-level app shielding, with a strict focus-shield screen and unlock countdown
- **Trusted contacts and accountability** - manage accountability partners who keep you honest
- **Emergency unlock requests** - request temporary access from a trusted contact with a reason (urgent call, important work task, personal emergency)
- **Stripe payments** - subscription and payment flows for premium focus features
- **Smart notifications** - Firebase Cloud Messaging plus timezone-aware scheduled local notifications
- **Offline-first data** - Hive local storage with secure storage for sensitive values
- **Networking** - Dio with typed error handling (fpdart), environment config, and structured logging

## Tech Stack

| Area | Technology |
| :--- | :--- |
| Framework | Flutter (Dart) |
| State management | Riverpod (`flutter_riverpod`) |
| Navigation | go_router |
| Dependency injection | get_it + injectable (code-generated) |
| Models and codegen | freezed, json_serializable, build_runner |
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
  features/   Feature modules, each with its own presentation and logic layers
  shared/     Shared widgets, models, and helpers used across features
ios/
  ShieldConfig/     Screen Time shield configuration extension
  ShieldMonitor/    Screen Time monitoring extension
```

I split the code by feature. Each feature keeps its own UI and logic. Dependency injection and code generation keep the code testable and the UI simple to read.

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

- iOS Screen Time shielding needs the Family Controls entitlement and a real device.
- Copy `.env.example` to `.env` (if present) and fill in your own keys before running. Never commit real secrets.

## License

This project is licensed under the MIT License - see [LICENSE](LICENSE) for details.

## Developer

I built this app. I'm [Md. Erfan Hasnat](https://github.com/erfanworks), a Flutter developer. I focus on apps that need native iOS and Android work.
Portfolio: https://shawon-flutter.vercel.app · LinkedIn: https://www.linkedin.com/in/erfan-hasnat-shawon-6471b238a
