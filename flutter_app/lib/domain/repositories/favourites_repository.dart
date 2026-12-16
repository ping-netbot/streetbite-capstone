import '../entities/meal.dart';

/// Contract for the current user's favourites, kept in Firestore.
abstract interface class FavouritesRepository {
  Stream<List<Meal>> watchFavourites(String uid);

  Future<void> addFavourite(String uid, Meal meal);

  Future<void> removeFavourite(String uid, String mealId);
}
