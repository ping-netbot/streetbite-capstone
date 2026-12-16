import '../entities/app_user.dart';

/// Contract for the Firestore user profile document.
abstract interface class ProfileRepository {
  Stream<AppUser> watchProfile(String uid);

  Future<void> updatePhoto(String uid, String base64Photo);
}
