import 'package:firebase_auth/firebase_auth.dart' as fb_auth;
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';

/// Handles sign-in using Firebase Authentication with the Google provider.
///
/// This is still a pure frontend integration: the app talks to Firebase's
/// managed Auth service and Google's OAuth servers — there is no custom
/// backend of ours involved anywhere in this flow.
///
/// Flow:
///  1. `google_sign_in` runs the native/web Google OAuth flow and returns
///     an ID token + access token.
///  2. Those tokens are wrapped into a Firebase `AuthCredential` via
///     `GoogleAuthProvider.credential(...)`.
///  3. Firebase Auth signs the user in with that credential, giving us a
///     `firebase_auth.User` (this is what the rest of the app reads).
///
/// Access is restricted to the VES Google Workspace domain: the Google
/// sign-in step also passes `hostedDomain: 'ves.ac.in'`, and we double
/// check the resulting Firebase user's email as a safety net.
///
/// IMPORTANT SETUP (see README.md for full steps):
///  - Create a Firebase project and run `flutterfire configure` to
///    generate a real `lib/firebase_options.dart`.
///  - Enable the **Google** sign-in provider in the Firebase console
///    (Authentication → Sign-in method).
///  - Android: add your SHA-1 (and SHA-256 for release) fingerprints in
///    the Firebase console and re-download `google-services.json` into
///    `android/app/`.
///  - iOS: add `GoogleService-Info.plist` to `ios/Runner/` and the
///    reversed client ID URL scheme to `Info.plist`.
class AuthService extends ChangeNotifier {
  AuthService._internal();
  static final AuthService instance = AuthService._internal();

  final fb_auth.FirebaseAuth _firebaseAuth = fb_auth.FirebaseAuth.instance;

  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: <String>['email', 'profile'],
    // Restrict sign-in to the VES Google Workspace domain, matching the
    // "Use your @ves.ac.in Google account" notice in the design.
    hostedDomain: 'ves.ac.in',
    // Needed on Android so `googleAuth.idToken` comes back non-null,
    // which Firebase needs to build the sign-in credential below.
    serverClientId: '1057845210966-1s82nvni74a4njsgb5q5urdmekk7qlmm.apps.googleusercontent.com',
  );

  fb_auth.User? get currentUser => _firebaseAuth.currentUser;
  bool get isSignedIn => currentUser != null;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  AuthService() {
    // Keep the app in sync if Firebase's auth state changes elsewhere
    // (e.g. token expiry, sign-out on another device).
    _firebaseAuth.authStateChanges().listen((_) => notifyListeners());
  }

  Future<bool> signInWithGoogle() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final googleAccount = await _googleSignIn.signIn();

      if (googleAccount == null) {
        // User cancelled the sign-in flow.
        _isLoading = false;
        notifyListeners();
        return false;
      }

      if (!googleAccount.email.toLowerCase().endsWith('@ves.ac.in')) {
        await _googleSignIn.signOut();
        _errorMessage = 'Please sign in with your @ves.ac.in Google account.';
        _isLoading = false;
        notifyListeners();
        return false;
      }

      final googleAuth = await googleAccount.authentication;
      final credential = fb_auth.GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential =
          await _firebaseAuth.signInWithCredential(credential);

      final email = userCredential.user?.email ?? '';
      if (!email.toLowerCase().endsWith('@ves.ac.in')) {
        await signOut();
        _errorMessage = 'Please sign in with your @ves.ac.in Google account.';
        _isLoading = false;
        notifyListeners();
        return false;
      }

      _isLoading = false;
      notifyListeners();
      return true;
    } on fb_auth.FirebaseAuthException catch (e) {
      _errorMessage = e.message ?? 'Sign-in failed. Please try again.';
      _isLoading = false;
      notifyListeners();
      return false;
    } catch (e) {
      _errorMessage = 'Sign-in failed. Please try again.';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> signOut() async {
    await _googleSignIn.signOut();
    await _firebaseAuth.signOut();
    notifyListeners();
  }

  /// Initials derived from the signed-in user's display name, used for the
  /// avatar badge (e.g. "Ayush Sharma" -> "AS").
  String get initials {
    final name = currentUser?.displayName ?? currentUser?.email ?? '?';
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return '?';
    if (parts.length == 1) {
      return parts.first.substring(0, 1).toUpperCase();
    }
    return (parts.first.substring(0, 1) + parts.last.substring(0, 1))
        .toUpperCase();
  }
}
