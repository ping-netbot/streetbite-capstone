import 'package:cloud_firestore/cloud_firestore.dart';

import '../../core/errors/app_error_type.dart';
import '../../core/errors/app_exception.dart';
import '../../core/services/firebase_bootstrap.dart';
import '../../core/services/firestore_service.dart';
import '../../domain/entities/meal.dart';
import '../models/meal_model.dart';

/// Favourites live in `users/{uid}/favourites/{mealId}`.
class FavouritesRemoteDataSource {
  FavouritesRemoteDataSource(this._firestore);

  final FirestoreService _firestore;

  Stream<List<Meal>> watchFavourites(String uid) async* {
    _ensureConfigured();
    yield* _firestore
        .favourites(uid)
        .orderBy('savedAt', descending: true)
        .snapshots()
        .map(
          (QuerySnapshot<Map<String, dynamic>> snapshot) => snapshot.docs
              .map(
                (QueryDocumentSnapshot<Map<String, dynamic>> doc) =>
                    MealModel.fromCacheJson(doc.data()),
              )
              .toList(growable: false),
        );
  }

  Future<void> addFavourite(String uid, Meal meal) async {
    _ensureConfigured();
    final MealModel model = MealModel.fromEntity(meal);
    await _firestore.favourites(uid).doc(meal.id).set(<String, dynamic>{
      ...model.toJson(),
      'savedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> removeFavourite(String uid, String mealId) async {
    _ensureConfigured();
    await _firestore.favourites(uid).doc(mealId).delete();
  }

  void _ensureConfigured() {
    if (!FirebaseBootstrap.isReady) {
      throw const AppException(AppErrorType.firebaseNotConfigured);
    }
  }
}
