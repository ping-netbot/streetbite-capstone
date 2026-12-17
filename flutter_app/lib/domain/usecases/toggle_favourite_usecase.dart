import '../entities/meal.dart';
import '../repositories/favourites_repository.dart';

/// Adds the meal to the user's favourites or removes it, depending on the
/// current state. Returns true when the meal is a favourite afterwards.
class ToggleFavouriteUseCase {
  const ToggleFavouriteUseCase(this._repository);

  final FavouritesRepository _repository;

  Future<bool> call({
    required String uid,
    required Meal meal,
    required bool isFavourite,
  }) async {
    if (isFavourite) {
      await _repository.removeFavourite(uid, meal.id);
      return false;
    }
    await _repository.addFavourite(uid, meal);
    return true;
  }
}
