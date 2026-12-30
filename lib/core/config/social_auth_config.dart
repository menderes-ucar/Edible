import 'package:flutter/foundation.dart';

/// Client IDs for native Google / Apple sign-in.
///
/// Provide them with --dart-define (or Codemagic environment variables):
///   GOOGLE_WEB_CLIENT_ID   OAuth "Web application" client id (also entered in
///                          Supabase > Auth > Providers > Google)
///   GOOGLE_IOS_CLIENT_ID   OAuth "iOS" client id (used on iOS only)
///
/// A button is only shown when its provider can work on the current platform.
abstract final class SocialAuthConfig {
  static const googleWebClientId = String.fromEnvironment(
    'GOOGLE_WEB_CLIENT_ID',
    defaultValue: '646290728344-vt95ncsie1aal867o5m7k47g85la2jff.apps.googleusercontent.com',
  );
  static const googleIosClientId = String.fromEnvironment('GOOGLE_IOS_CLIENT_ID');

  static bool get googleAvailable {
    if (kIsWeb) return false;
    if (googleWebClientId.trim().isEmpty) return false;
    // iOS also needs its own client id.
    if (defaultTargetPlatform == TargetPlatform.iOS &&
        googleIosClientId.trim().isEmpty) {
      return false;
    }
    return defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS;
  }

  /// Native "Sign in with Apple" (iOS). Apple requires it whenever another
  /// third-party login is offered in an iOS app.
  /// Android uses Supabase's web OAuth flow; enable after Apple is configured.
  static const appleAndroidEnabled = bool.fromEnvironment('APPLE_ANDROID_SIGN_IN');
  static const oauthRedirect = 'com.mndrs.edible://login-callback';

  static bool get appleAvailable =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.iOS ||
          (defaultTargetPlatform == TargetPlatform.android && appleAndroidEnabled));
}
