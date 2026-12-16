import '../entities/meal.dart';

/// Contract for the live menu. The data layer decides whether a request is
/// served by the network or by the local cache.
abstract interface class MealRepository {
  Future<List<Meal>> getMeals({bool forceRefresh = false});

  Future<List<Meal>> getCachedMeals();

  Future<void> cacheMeals(List<Meal> meals);
}
