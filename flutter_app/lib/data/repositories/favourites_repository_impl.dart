import '../../domain/entities/meal.dart';
import '../../domain/repositories/favourites_repository.dart';
import '../datasources/favourites_remote_data_source.dart';

/// Implementation of [FavouritesRepository] backed by Firestore.
class FavouritesRepositoryImpl implements FavouritesRepository {
  const FavouritesRepositoryImpl(this._remote);

  final FavouritesRemoteDataSource _remote;

  @override
  Stream<List<Meal>> watchFavourites(String uid) =>
      _remote.watchFavourites(uid);

  @override
  Future<void> addFavourite(String uid, Meal meal) =>
      _remote.addFavourite(uid, meal);

  @override
  Future<void> removeFavourite(String uid, String mealId) =>
      _remote.removeFavourite(uid, mealId);
}
