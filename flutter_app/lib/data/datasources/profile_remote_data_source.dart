import 'package:cloud_firestore/cloud_firestore.dart';

import '../../core/errors/app_error_type.dart';
import '../../core/errors/app_exception.dart';
import '../../core/services/firebase_bootstrap.dart';
import '../../core/services/firestore_service.dart';
import '../../domain/entities/app_user.dart';
import '../models/app_user_model.dart';

/// Reads and writes the `users/{uid}` profile document.
class ProfileRemoteDataSource {
  ProfileRemoteDataSource(this._firestore);

  final FirestoreService _firestore;

  Stream<AppUser> watchProfile(String uid) async* {
    _ensureConfigured();
    yield* _firestore
        .userDocument(uid)
        .snapshots()
        .map(
          (DocumentSnapshot<Map<String, dynamic>> snapshot) =>
              AppUserModel.fromJson(
                snapshot.data() ?? <String, dynamic>{},
                uid: uid,
              ),
        );
  }

  Future<void> updatePhoto(String uid, String base64Photo) async {
    _ensureConfigured();
    try {
      await _firestore.userDocument(uid).set(<String, dynamic>{
        'photoBase64': base64Photo,
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
    } on FirebaseException catch (error) {
      throw AppException(AppErrorType.server, message: error.code);
    }
  }

  void _ensureConfigured() {
    if (!FirebaseBootstrap.isReady) {
      throw const AppException(AppErrorType.firebaseNotConfigured);
    }
  }
}
