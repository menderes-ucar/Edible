import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../core/config/social_auth_config.dart';
import '../../../../core/services/supabase_service.dart';

/// Native Google / Apple sign-in that exchanges the provider ID token with
/// Supabase (`signInWithIdToken`). Both methods return `false` when the user
/// cancels, and throw on real errors.
class SocialAuthDataSource {
  SupabaseClient _requireClient() {
    final client = SupabaseService.client;
    if (client == null) {
      throw StateError('Supabase is not configured.');
    }
    return client;
  }

  Future<bool> signInWithGoogle() async {
    final client = _requireClient();

    final googleSignIn = GoogleSignIn(
      clientId: SocialAuthConfig.googleIosClientId.trim().isEmpty
          ? null
          : SocialAuthConfig.googleIosClientId.trim(),
      serverClientId: SocialAuthConfig.googleWebClientId.trim(),
      scopes: const ['email', 'profile'],
    );

    // Always show the account chooser instead of silently reusing the last one.
    try {
      await googleSignIn.signOut();
    } catch (_) {}

    final account = await googleSignIn.signIn();
    if (account == null) return false; // cancelled

    final authentication = await account.authentication;
    final idToken = authentication.idToken;
    if (idToken == null || idToken.isEmpty) {
      throw StateError('Google did not return an ID token.');
    }

    await client.auth.signInWithIdToken(
      provider: OAuthProvider.google,
      idToken: idToken,
      accessToken: authentication.accessToken,
    );
    return true;
  }

  Future<bool> signInWithApple() async {
    final client = _requireClient();

    if (defaultTargetPlatform == TargetPlatform.android) {
      await client.auth.signInWithOAuth(
        OAuthProvider.apple,
        redirectTo: SocialAuthConfig.oauthRedirect,
        authScreenLaunchMode: LaunchMode.externalApplication,
      );
      return false; // the session arrives through the deep link
    }

    final rawNonce = _randomNonce();
    final hashedNonce = sha256.convert(utf8.encode(rawNonce)).toString();

    final AuthorizationCredentialAppleID credential;
    try {
      credential = await SignInWithApple.getAppleIDCredential(
        scopes: const [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
        nonce: hashedNonce,
      );
    } on SignInWithAppleAuthorizationException catch (error) {
      if (error.code == AuthorizationErrorCode.canceled) return false;
      rethrow;
    }

    final idToken = credential.identityToken;
    if (idToken == null || idToken.isEmpty) {
      throw StateError('Apple did not return an identity token.');
    }

    await client.auth.signInWithIdToken(
      provider: OAuthProvider.apple,
      idToken: idToken,
      nonce: rawNonce,
    );

    // Apple only sends the name on the very first sign-in, so store it now.
    final given = credential.givenName?.trim() ?? '';
    final family = credential.familyName?.trim() ?? '';
    if (given.isNotEmpty || family.isNotEmpty) {
      try {
        await client.auth.updateUser(
          UserAttributes(
            data: {
              if (given.isNotEmpty) 'first_name': given,
              if (family.isNotEmpty) 'last_name': family,
              'display_name': '$given $family'.trim(),
            },
          ),
        );
      } catch (_) {
        // The account exists and is signed in; a missing name is not fatal.
      }
    }
    return true;
  }

  String _randomNonce([int length = 32]) {
    const charset =
        '0123456789ABCDEFGHIJKLMNOPQRSTUVXYZabcdefghijklmnopqrstuvwxyz-._';
    final random = Random.secure();
    return List.generate(length, (_) => charset[random.nextInt(charset.length)])
        .join();
  }
}
