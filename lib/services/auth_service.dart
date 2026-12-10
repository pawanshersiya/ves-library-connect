// import 'package:firebase_auth/firebase_auth.dart' as fb_auth;
// import 'package:flutter/foundation.dart';
// import 'package:google_sign_in/google_sign_in.dart';
//
//
// class AuthService extends ChangeNotifier {
//   AuthService._internal();
//   static final AuthService instance = AuthService._internal();
//
//   final fb_auth.FirebaseAuth _firebaseAuth = fb_auth.FirebaseAuth.instance;
//
//   final GoogleSignIn _googleSignIn = GoogleSignIn(
//     scopes: <String>['email', 'profile'],
//     // Restrict sign-in to the VES Google Workspace domain, matching the
//     // "Use your @ves.ac.in Google account" notice in the design.
//     hostedDomain: 'ves.ac.in',
//     // Needed on Android so `googleAuth.idToken` comes back non-null,
//     // which Firebase needs to build the sign-in credential below.
//     serverClientId: '1057845210966-1s82nvni74a4njsgb5q5urdmekk7qlmm.apps.googleusercontent.com',
//   );
//
//   fb_auth.User? get currentUser => _firebaseAuth.currentUser;
//   bool get isSignedIn => currentUser != null;
//
//   String? _errorMessage;
//   String? get errorMessage => _errorMessage;
//
//   bool _isLoading = false;
//   bool get isLoading => _isLoading;
//
//   AuthService() {
//     // Keep the app in sync if Firebase's auth state changes elsewhere
//     // (e.g. token expiry, sign-out on another device).
//     _firebaseAuth.authStateChanges().listen((_) => notifyListeners());
//   }
//
//   Future<bool> signInWithGoogle() async {
//     _isLoading = true;
//     _errorMessage = null;
//     notifyListeners();
//
//     try {
//       final googleAccount = await _googleSignIn.signIn();
//
//       if (googleAccount == null) {
//         // User cancelled the sign-in flow.
//         _isLoading = false;
//         notifyListeners();
//         return false;
//       }
//
//       if (!googleAccount.email.toLowerCase().endsWith('@ves.ac.in')) {
//         await _googleSignIn.signOut();
//         _errorMessage = 'Please sign in with your @ves.ac.in Google account.';
//         _isLoading = false;
//         notifyListeners();
//         return false;
//       }
//
//       final googleAuth = await googleAccount.authentication;
//       final credential = fb_auth.GoogleAuthProvider.credential(
//         accessToken: googleAuth.accessToken,
//         idToken: googleAuth.idToken,
//       );
//
//       final userCredential =
//           await _firebaseAuth.signInWithCredential(credential);
//
//       final email = userCredential.user?.email ?? '';
//       if (!email.toLowerCase().endsWith('@ves.ac.in')) {
//         await signOut();
//         _errorMessage = 'Please sign in with your @ves.ac.in Google account.';
//         _isLoading = false;
//         notifyListeners();
//         return false;
//       }
//
//       _isLoading = false;
//       notifyListeners();
//       return true;
//     } on fb_auth.FirebaseAuthException catch (e) {
//       _errorMessage = e.message ?? 'Sign-in failed. Please try again.';
//       _isLoading = false;
//       notifyListeners();
//       return false;
//     } catch (e) {
//       _errorMessage = 'Sign-in failed. Please try again.';
//       _isLoading = false;
//       notifyListeners();
//       return false;
//     }
//   }
//
//   Future<void> signOut() async {
//     await _googleSignIn.signOut();
//     await _firebaseAuth.signOut();
//     notifyListeners();
//   }
//
//   /// Initials derived from the signed-in user's display name, used for the
//   /// avatar badge (e.g. "Ayush Sharma" -> "AS").
//   String get initials {
//     final name = currentUser?.displayName ?? currentUser?.email ?? '?';
//     final parts = name.trim().split(RegExp(r'\s+'));
//     if (parts.isEmpty || parts.first.isEmpty) return '?';
//     if (parts.length == 1) {
//       return parts.first.substring(0, 1).toUpperCase();
//     }
//     return (parts.first.substring(0, 1) + parts.last.substring(0, 1))
//         .toUpperCase();
//   }
// }



import 'package:firebase_auth/firebase_auth.dart' as fb_auth;
import 'package:flutter/foundation.dart';
import 'package:flutter_appauth/flutter_appauth.dart';

/// Handles sign-in using Firebase Authentication with Google, via a real
/// browser-hosted OAuth flow (Chrome Custom Tabs) instead of the native
/// Android account picker.
///
/// Why an "iOS"-type OAuth client on an Android app: Google's Android-type
/// OAuth clients only work with the native SDK (Play Services), which
/// validates via package name + SHA-1 signature rather than a redirect
/// URI — they reject generic browser-redirect flows outright
/// ("Error 400: invalid_request"). Google's iOS-type clients, however,
/// are allowed to use a custom URI-scheme redirect for this kind of
/// installed-app flow, so we use one purely for that capability — no
/// real iOS app is involved.
///
/// `prompt=login` forces Google to show its full hosted sign-in page
/// (email + password) every time, instead of silently reusing the
/// device's existing Google session. The password is still only ever
/// typed into Google's own page — this app never sees or handles it.
///
/// REQUIRED SETUP (see README.md):
///  - In android/app/build.gradle.kts, inside defaultConfig, add:
///      manifestPlaceholders["appAuthRedirectScheme"] =
///          "com.googleusercontent.apps.1057845210966-oa83mejfcm7aumerm3qlbednr5jviq0k"
class AuthService extends ChangeNotifier {
  AuthService._internal();
  static final AuthService instance = AuthService._internal();

  final fb_auth.FirebaseAuth _firebaseAuth = fb_auth.FirebaseAuth.instance;
  final FlutterAppAuth _appAuth = const FlutterAppAuth();

  // The iOS-type OAuth client created specifically to support the
  // custom-scheme redirect used by this browser-based flow.
  static const String _oauthClientId =
      '1057845210966-oa83mejfcm7aumerm3qlbednr5jviq0k.apps.googleusercontent.com';

  // Google's convention for this client type: the "reversed client ID"
  // (com.googleusercontent.apps.<the part before .apps.googleusercontent.com>)
  // used as a custom URI scheme. Must exactly match the
  // manifestPlaceholders["appAuthRedirectScheme"] entry in
  // android/app/build.gradle.kts.
  static const String _redirectUri =
      'com.googleusercontent.apps.1057845210966-oa83mejfcm7aumerm3qlbednr5jviq0k:/oauth2redirect';

  fb_auth.User? get currentUser => _firebaseAuth.currentUser;
  bool get isSignedIn => currentUser != null;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  AuthService() {
    _firebaseAuth.authStateChanges().listen((_) => notifyListeners());
  }

  Future<bool> signInWithGoogle() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final result = await _appAuth.authorizeAndExchangeCode(
        AuthorizationTokenRequest(
          _oauthClientId,
          _redirectUri,
          issuer: 'https://accounts.google.com',
          scopes: const ['openid', 'email', 'profile'],
          // Forces Google's full sign-in screen (email + password)
          // instead of silently reusing the device's existing session.
          promptValues: const ['login'],
          additionalParameters: const {
            // Hints Google to show only @ves.ac.in accounts. This is
            // only a UI hint, not a hard restriction, so we still
            // verify the resulting email below.
            'hd': 'ves.ac.in',
          },
        ),
      );

      if (result == null || result.idToken == null) {
        // User cancelled, or the browser flow was closed early.
        _isLoading = false;
        notifyListeners();
        return false;
      }

      final credential = fb_auth.GoogleAuthProvider.credential(
        idToken: result.idToken,
        accessToken: result.accessToken,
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