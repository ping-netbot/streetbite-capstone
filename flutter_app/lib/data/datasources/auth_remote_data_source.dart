import 'package:firebase_auth/firebase_auth.dart';

import '../../core/errors/app_error_type.dart';
import '../../core/errors/app_exception.dart';
import '../../core/services/firebase_bootstrap.dart';
import '../../domain/entities/app_user.dart';
import '../models/app_user_model.dart';

/// Firebase Authentication, wrapped so the repository sees [AppUser] only.
class AuthRemoteDataSource {
  AuthRemoteDataSource({FirebaseAuth? auth}) : _auth = auth;

  /// Null when Firebase could not be initialised (no google-services.json).
  final FirebaseAuth? _auth;

  Stream<AppUser?> authStateChanges() async* {
    final FirebaseAuth? auth = _auth;
    if (!FirebaseBootstrap.isReady || auth == null) {
      yield null;
      return;
    }
    yield* auth.authStateChanges().map(_toAppUser);
  }

  AppUser? get currentUser {
    final FirebaseAuth? auth = _auth;
    if (!FirebaseBootstrap.isReady || auth == null) {
      return null;
    }
    return _toAppUser(auth.currentUser);
  }

  Future<AppUser> signIn({
    required String email,
    required String password,
  }) async {
    _ensureConfigured();
    try {
      final UserCredential credential = await _auth!.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      final User? user = credential.user;
      if (user == null) {
        throw const AppException(AppErrorType.auth, message: 'user-not-found');
      }
      return _toAppUser(user)!;
    } on FirebaseAuthException catch (error) {
      throw AppException(AppErrorType.auth, message: error.code);
    }
  }

  Future<AppUser> signUp({
    required String fullName,
    required String email,
    required String password,
  }) async {
    _ensureConfigured();
    try {
      final UserCredential credential = await _auth!
          .createUserWithEmailAndPassword(email: email, password: password);
      final User? user = credential.user;
      if (user == null) {
        throw const AppException(AppErrorType.auth, message: 'user-not-found');
      }
      await user.updateDisplayName(fullName);
      return _toAppUser(user, displayNameOverride: fullName)!;
    } on FirebaseAuthException catch (error) {
      throw AppException(AppErrorType.auth, message: error.code);
    }
  }

  Future<void> signOut() async {
    final FirebaseAuth? auth = _auth;
    if (!FirebaseBootstrap.isReady || auth == null) {
      return;
    }
    await auth.signOut();
  }

  void _ensureConfigured() {
    if (!FirebaseBootstrap.isReady || _auth == null) {
      throw const AppException(AppErrorType.firebaseNotConfigured);
    }
  }

  AppUser? _toAppUser(User? user, {String? displayNameOverride}) {
    if (user == null) {
      return null;
    }
    return AppUserModel(
      uid: user.uid,
      email: user.email ?? '',
      displayName: displayNameOverride ?? user.displayName ?? '',
      memberSince: user.metadata.creationTime,
    );
  }
}
