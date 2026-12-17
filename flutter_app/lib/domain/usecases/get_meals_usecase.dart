import '../entities/meal.dart';
import '../repositories/meal_repository.dart';

/// Loads the live menu, falling back to the cached copy when the API fails.
class GetMealsUseCase {
  const GetMealsUseCase(this._repository);

  final MealRepository _repository;

  Future<List<Meal>> call({bool forceRefresh = false}) =>
      _repository.getMeals(forceRefresh: forceRefresh);
}
