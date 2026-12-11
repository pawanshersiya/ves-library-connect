<p align="center">
  <img src="assets/images/ves_logo.png" alt="VES Library Connect logo" width="110" />
</p>

<h1 align="center">VES Library Connect</h1>

<p align="center">
  A single place for students and staff to access library services, research tools, study-space booking, and library support.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter&logoColor=white" alt="Flutter" />
  <img src="https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart&logoColor=white" alt="Dart" />
  <img src="https://img.shields.io/badge/Authentication-Firebase-orange?logo=firebase&logoColor=white" alt="Firebase Authentication" />
  <img src="https://img.shields.io/badge/Platform-Android%20%7C%20iOS-blue" alt="Android and iOS" />
</p>

---

## ✨ Project Overview

**VES Library Connect** is a Flutter mobile app that brings the VES library's frequently used digital services together in one easy-to-navigate interface. After signing in with an eligible VES account, users can find library resources, open research platforms, explore room-booking services, and reach library support from the app.

The app is designed to make common library tasks easier to discover on mobile. Its home screen groups services into clear sections, while the Contact and Profile screens provide support links and account-related options.

## ✅ Features

- **VES account sign-in** — Google identity authentication is handled with Firebase Authentication and Google Cloud identity services. Access is limited to VES email accounts (`@ves.ac.in`).
- **Library home screen** — A welcoming dashboard organizes library links and services into clear sections.
- **Library catalog access** — Open the KOHA Web OPAC to search the library catalog.
- **Research resources** — Find services such as DrillBit and DSpace from the same app.
- **Study-space booking** — Quickly access the Room Booking service.
- **Library forms and recommendations** — Reach reading recommendations, book suggestions, feedback, and other library forms.
- **Contact screen** — Find library contact and support options.
- **Profile screen** — View account information, update the profile photo, and sign out.
- **Embedded web pages** — Open supported services within the app; services that require a full browser can open externally.

## 🧰 Tech Stack

| Area | Technology |
|---|---|
| App framework | Flutter |
| Language | Dart |
| Authentication | Firebase Authentication with Google OAuth / Google Cloud identity services |
| In-app web content | `flutter_inappwebview` |
| External links | `url_launcher`, `android_intent_plus` |
| Local preferences and profile photo | `shared_preferences`, `image_picker`, `path_provider` |
| Typography | `google_fonts` |

## 🎥 Demo

Add the app demo GIF to `Projectassets/demo/ves_library_connect.gif` to display it here.

<p align="center">
  <img src="Projectassets/demo/ves_library_connect.gif" width="300" alt="VES Library Connect app demo" />
</p>

---

## 📸 Screenshots

Place the screenshots in `Projectassets/screenshots/` using the filenames below. The images will appear here as soon as you add them.

| Home Page | KOHA Web OPAC | DrillBit |
|---|---|---|
| ![Home Page](Projectassets/screenshots/homepage.png) | ![KOHA Web OPAC](Projectassets/screenshots/kohoweb-opac.png) | ![DrillBit](Projectassets/screenshots/drillbit.png) |

| DSpace | Room Booking | Contact Screen |
|---|---|---|
| ![DSpace](Projectassets/screenshots/dspace.png) | ![Room Booking](Projectassets/screenshots/roombooking.png) | ![Contact Screen](Projectassets/screenshots/contact-screen.png) |

| Profile Screen |
|---|
| ![Profile Screen](Projectassets/screenshots/profile-screen.png) |

## 🚀 Getting Started

### Prerequisites

- Flutter SDK compatible with the project (Dart SDK `>=3.3.0 <4.0.0`)
- Android Studio or VS Code with the Flutter and Dart extensions
- A configured Firebase project with Google as an enabled sign-in provider

### Run the app

```bash
# Clone the repository
git clone https://github.com/pawanshersiya/-ves-library-connect.git
cd -ves-library-connect

# Install packages
flutter pub get

# Launch on a connected device or emulator
flutter run
```

Firebase configuration is provided through `lib/firebase_options.dart`. To use a different Firebase project, configure the app with the FlutterFire CLI and enable Google sign-in in Firebase Authentication. For Android OAuth setup, register the app's signing fingerprints in the Firebase project.

## 🗂️ Project Structure

```text
lib/
├── main.dart                    # App startup and Firebase initialization
├── firebase_options.dart        # Firebase platform configuration
├── models/                      # Library resource data model
├── screens/                     # Login, home, contact, profile, and web views
├── services/                    # Authentication and profile-photo helpers
├── theme/                       # Shared colors and app styling
└── widgets/                     # Reusable cards, avatar, and navigation

assets/images/                   # App and library-service logos
Projectassets/
├── demo/                        # Demo GIF
└── screenshots/                 # App screenshots
```

## 🖼️ Included Logos

The app logo and service logos are in [`assets/images/`](assets/images/), including VES, KOHA, DrillBit, DSpace, and Room Booking. These are used by the app interface and can also help identify the corresponding screenshot sections.

## 👨‍💻 Maintainer

**Pawan Shersiya**

[![GitHub](https://img.shields.io/badge/GitHub-pawan--shersiya-181717?logo=github)](https://github.com/pawanshersiya)

---
