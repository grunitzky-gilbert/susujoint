<div align="center">

# susujoint

**Digital Rotating Savings & Credit Association (Susu) Platform**

[![Google Play](https://img.shields.io/badge/Google_Play-susujoints.com.susujoints-01875F?style=flat-square&logo=google-play)](https://play.google.com/store/apps/details?id=susujoints.com.susujoints&hl=en)
[![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?style=flat-square&logo=flutter)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-%3E%3D3.1.0%20%3C4.0.0-0175C2?style=flat-square&logo=dart)](https://dart.dev)
[![Version](https://img.shields.io/badge/Version-23.0.0-success?style=flat-square)]()
[![License](https://img.shields.io/badge/License-Proprietary-lightgrey?style=flat-square)]()

*A subsidiary initiative by **GILBERT GRUNITZKY** (registered with the Registrar General's Department in Ghana)*

</div>

---

## Overview

**susujoint** (`susujoints.com.susujoints`) automates the traditional rotating savings and credit association (*Susu*) system through community funding. Built with Flutter, it enables groups of members to pool recurring contributions on shared cycles—such as 10 members contributing GHS 10 daily so each participant receives GHS 100 every 10 days—promoting community savings discipline and mutual financial support.

---

## Table of Contents

- [Core Features & Mechanics](#core-features--mechanics)
- [Fee & Payout Rules](#fee--payout-rules)
- [Technology Stack](#technology-stack)
- [Project Assets](#project-assets)
- [Prerequisites](#prerequisites)
- [Getting Started](#getting-started)
- [Quality Assurance & Testing](#quality-assurance--testing)
- [Build & Deployment](#build--deployment)
- [Support & Contact](#support--contact)

---

## Core Features & Mechanics

- **Automated Community Susu Cycles:** Coordinate group contributions on recurring schedules (such as daily contribution cycles) with structured payouts per cycle.
- **Payments & Card Support:** Integrates Paystack (`flutter_paystack_plus`) and credit card UI components (`flutter_credit_card`) alongside local and mobile money payment branding assets.
- **Analytics & Progress Tracking:** Visualizes savings and cycle progress with Syncfusion Charts (`syncfusion_flutter_charts`) and `percent_indicator`.
- **Multi-Channel Notifications & Analytics:** Supports push notifications (`firebase_messaging`), local alerts (`flutter_local_notifications`), email (`mailer`), Firebase Analytics (`firebase_analytics`), Facebook App Events (`facebook_app_events`), and mobile ads (`google_mobile_ads`).
- **Beneficiary Funding Rule:** Current beneficiaries of an active funding or contribution cycle cannot self-fund during that cycle.

---

## Fee & Payout Rules

Key platform rules documented on the Google Play listing:

| Rule / Fee Type | Details |
| :--- | :--- |
| **Onboarding Fee** | One-time onboarding fee of **GHS 2** |
| **Self-Funding Restriction** | Current beneficiaries of active funding or contribution cycles cannot fund themselves |
| **Asset Swap Fee** | **5% swapping fee** charged on assets swapped into the wallet for withdrawal |
| **Withdrawal Fee** | **No fee** charged for withdrawal |

---

## Technology Stack

| Layer | Technologies & Packages |
| :--- | :--- |
| **Framework & Language** | Flutter, Dart SDK `>=3.1.0 <4.0.0` |
| **Backend & Cloud** | Firebase Core (`^2.15.0`), Firebase Auth (`^4.7.1`), Cloud Firestore (`^4.8.3`), Firebase Storage (`^11.2.5`), Firebase Messaging (`^14.6.5`), Firebase Analytics (`^10.5.1`) |
| **State Management** | GetX (`get`), Provider (`provider`), Equatable (`equatable`) |
| **Payments & Monetization** | Flutter Paystack Plus (`^1.0.2`), Flutter Credit Card (`^3.0.7`), Google Mobile Ads (`^4.0.0`), Facebook App Events (`^0.19.2`) |
| **Data Visualization** | Syncfusion Flutter Charts (`^21.1.41`), Percent Indicator (`^4.2.3`) |
| **Media & UI** | Video Player (`video_player`), Photo View (`photo_view`), Image Picker (`1.0.7`), Flutter SVG (`^2.0.7`), Multiavatar (`^0.1.5`), Badges (`^3.1.1`) |
| **Utilities & Comms** | Flutter Local Notifications (`^15.1.0+1`), Mailer (`^5.0.0`), URL Launcher (`^6.2.4`), URL Strategy (`^0.3.0`), Share Plus (`^4.0.4`) 

---

## Project Assets

Static assets registered in `pubspec.yaml`:

```text
assets/
├── intro.mp4
├── bg.png
├── card_bg.png
├── mastercard.png
└── images/
    ├── logo.png
    ├── main.png
    ├── main_1.png
    ├── main_3.png
    ├── card.jpg
    ├── Mac.jpg
    ├── web.jpg
    ├── appStore.jpg
    ├── playstore.png
    ├── windowsStore.png
    ├── mtn.png
    ├── vodafone.png
    ├── airtel.png
    ├── tigo.jpg
    ├── mpesa.png
    ├── wa.jpeg
    ├── img_not_available.jpeg
    ├── yoga-icon.png
    └── mimi1.gif – mimi9.gif
```

---

## Prerequisites

Ensure your development environment has the following tools and credentials configured:

- **Flutter SDK** compatible with Dart `>=3.1.0 <4.0.0`
- **Firebase CLI & FlutterFire CLI** configured for the target Firebase project
- **Paystack & Ad/Analytics Credentials:** Required API keys/IDs for Paystack, Google Mobile Ads, and Facebook App Events
- **Platform SDKs:** Android Studio / Android SDK (and Xcode if building for iOS)

---

## Getting Started

1. **Clone the repository**
   ```bash
   git clone https://github.com/grunitzky-gilbert/susujoint.git
   cd susujoints
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure Firebase & platform credentials**
   - Place `google-services.json` in `android/app/` (and `GoogleService-Info.plist` in `ios/Runner/` if targeting iOS).
   - Configure `lib/firebase_options.dart` and required payment, analytics, and ad SDK keys before running.

4. **Run the application**
   ```bash
   # Launch on a connected Android device or emulator
   flutter run

   # Launch on web (if enabled for your target)
   flutter run -d chrome
   ```

---

## Quality Assurance & Testing

Run static analysis and unit/widget tests before committing or releasing:

```bash
flutter analyze
flutter test
```

---

## Build & Deployment

Generate production release artifacts for distribution:

```bash
# Android (Google Play App Bundle & APK)
flutter build appbundle --release
flutter build apk --release

# iOS (if configured)
flutter build ios --release

# Web (if configured)
flutter build web --release
```

---

## Support & Contact

- **Google Play Listing:** [https://play.google.com/store/apps/details?id=susujoints.com.susujoints&hl=en](https://play.google.com/store/apps/details?id=susujoints.com.susujoints&hl=en)
- **Support Email:** fastlinea1@gmail.com
- **Phone:** `+233 546 343 566`
- **Developer / Organization:** Gilbert Edem Kofi Grunitzky
