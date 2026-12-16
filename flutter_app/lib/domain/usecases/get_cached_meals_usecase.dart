import '../entities/meal.dart';
import '../repositories/meal_repository.dart';

/// Reads the menu that was stored on the device by the previous session.
class GetCachedMealsUseCase {
  const GetCachedMealsUseCase(this._repository);

  final MealRepository _repository;

  Future<List<Meal>> call() => _repository.getCachedMeals();
}
