import '../entities/app_user.dart';

/// Contract for authentication. Implemented in the data layer with Firebase.
abstract interface class AuthRepository {
  Stream<AppUser?> authStateChanges();

  AppUser? get currentUser;

  Future<AppUser> signIn({required String email, required String password});

  Future<AppUser> signUp({
    required String fullName,
    required String email,
    required String password,
  });

  Future<void> signOut();
}
