import '../entities/app_user.dart';

abstract interface class AuthRepository {
  Stream<AppUser?> authStateChanges();
  AppUser? get currentUser;

  Future<void> signInWithEmail({
    required String email,
    required String password,
  });

  Future<void> signUpWithEmail({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required int age,
    required String hometown,
    required String gender,
  });

  /// Native Google / Apple sign-in. Return false when the user cancelled.
  Future<bool> signInWithGoogle();
  Future<bool> signInWithApple();

  Future<void> signOut();
  Future<void> deleteAccount();
}
