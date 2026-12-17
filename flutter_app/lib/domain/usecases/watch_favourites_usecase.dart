import '../entities/meal.dart';
import '../repositories/favourites_repository.dart';

/// Streams the signed-in user's favourites straight from Firestore.
class WatchFavouritesUseCase {
  const WatchFavouritesUseCase(this._repository);

  final FavouritesRepository _repository;

  Stream<List<Meal>> call(String uid) => _repository.watchFavourites(uid);
}
