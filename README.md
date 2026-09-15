# VES Library Connect (Flutter)

A pure-frontend Flutter recreation of the VES Library Connect Figma design:
Splash → Google Sign-In (via Firebase Authentication) → Home → Contact →
Profile, with a bottom nav.

**No custom backend.** Sign-in is handled by **Firebase Authentication**
(Google provider) — Firebase and Google's own servers do the work, there's
no server of ours in the loop. All resource tiles (MyLoft, N-List,
DrillBit, etc.) are static UI; hook them up to real destinations whenever
you're ready.

The **"Send a Message"** form from the original Contact screen has been
removed, as requested. The Contact screen ends with the "Open LRC
Feedback Form" button and social icons.

## How sign-in works

1. `google_sign_in` runs the native Google OAuth flow and returns tokens.
2. Those tokens become a Firebase `AuthCredential`
   (`GoogleAuthProvider.credential(...)`).
3. Firebase Auth signs the user in with that credential
   (`lib/services/auth_service.dart`).
4. The rest of the app reads the resulting `firebase_auth.User` (name,
   email, avatar initials) — no local database, no server.

Access stays restricted to `@ves.ac.in` accounts, checked both at the
Google sign-in step (`hostedDomain`) and again on the Firebase user's
email as a safety net.

## 1. Install dependencies

```bash
flutter pub get
```

## 2. Create a Firebase project & configure the app

1. Go to the [Firebase Console](https://console.firebase.google.com/),
   create a new project (or reuse an existing Google Cloud project tied
   to VES).
2. Install the FlutterFire CLI if you haven't already:
   ```bash
   dart pub global activate flutterfire_cli
   ```
3. From the project root, run:
   ```bash
   flutterfire configure
   ```
   Select your Firebase project and the platforms you want (Android,
   iOS, Web, macOS). This **overwrites** the placeholder
   `lib/firebase_options.dart` in this project with your real config —
   you must do this before running the app.
4. In the Firebase Console, go to **Authentication → Sign-in method** and
   **enable the Google provider**.

## 3. Platform-specific Google Sign-In setup

### Android
1. In the Firebase Console → Project settings → your Android app, add
   your debug/release **SHA-1** (and SHA-256) fingerprints:
   ```bash
   cd android && ./gradlew signingReport
   ```
2. Re-download `google-services.json` after adding fingerprints and
   place it in `android/app/` (FlutterFire CLI usually does this for
   you, but re-download after adding SHA fingerprints).
3. Ensure `android/build.gradle` and `android/app/build.gradle` apply the
   Google Services Gradle plugin (FlutterFire CLI sets this up
   automatically).

### iOS
1. `GoogleService-Info.plist` should already be placed in `ios/Runner/`
   by `flutterfire configure`.
2. Add the `REVERSED_CLIENT_ID` (found in that plist) as a URL scheme in
   `ios/Runner/Info.plist` under `CFBundleURLTypes`.

### Web (if you build for web)
`flutterfire configure` adds the web config automatically. Make sure the
authorized domain (e.g. `localhost` during dev, your real domain in
production) is listed under **Authentication → Settings → Authorized
domains** in the Firebase Console.

## 4. Run

```bash
flutter run
```

## Troubleshooting: Gradle sync / "Could not install Gradle distribution"

If Android Studio fails to sync with something like:
```
Could not install Gradle distribution from '...gradle-9.0-milestone-1-bin.zip'.
Reason: java.net.SocketTimeoutException: Read timed out
```
this is a network/tooling issue, not a code issue:
- Retry the sync (temporary network hiccups are common).
- Pin to a stable Gradle version in
  `android/gradle/wrapper/gradle-wrapper.properties`:
  ```properties
  distributionUrl=https\://services.gradle.org/distributions/gradle-8.9-bin.zip
  ```
- If behind a proxy/VPN, configure it in Android Studio's HTTP Proxy
  settings, or disable the VPN temporarily.

## Project structure

```
lib/
  main.dart               # Initializes Firebase, then runs the app
  firebase_options.dart   # PLACEHOLDER — replace via `flutterfire configure`
  theme/                  # colors + ThemeData
  models/                 # ResourceItem model
  services/               # AuthService (Firebase Auth + Google Sign-In)
  screens/                # splash, login, home, contact, profile
  widgets/                # resource card, section label, bottom nav
```

## Notes

- Department and Student ID on the Profile screen are placeholder values
  (`BE Computer Engineering` / `VES2021CS087`) since there's no backend —
  swap `_ProfileField` values in `profile_screen.dart` for real data
  whenever you wire one up (e.g. Firestore, if you want to add it later).
- Resource tiles on Home currently show a "coming soon" snackbar when
  tapped — replace `_openPlaceholder` calls with real navigation/URLs as
  needed.
