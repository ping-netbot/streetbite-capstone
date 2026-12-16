import '../models/meal_model.dart';

/// A source of meals: the live API or the on-device cache.
abstract interface class MealDataSource {
  Future<List<MealModel>> fetchMeals();
}
