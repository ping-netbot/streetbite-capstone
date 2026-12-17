import 'meal_model.dart';

/// Wraps the `{"meals": [...]}` envelope returned by TheMealDB.
class MealListModel {
  const MealListModel(this.meals);

  final List<MealModel> meals;

  factory MealListModel.fromApiJson(Map<String, dynamic> json) {
    final Object? raw = json['meals'];
    if (raw is! List) {
      return const MealListModel(<MealModel>[]);
    }
    return MealListModel(
      raw
          .whereType<Map<Object?, Object?>>()
          .map(
            (Map<Object?, Object?> item) =>
                MealModel.fromApiJson(Map<String, dynamic>.from(item)),
          )
          .toList(growable: false),
    );
  }

  factory MealListModel.fromCacheJson(List<Object?> json) {
    return MealListModel(
      json
          .whereType<Map<Object?, Object?>>()
          .map(
            (Map<Object?, Object?> item) =>
                MealModel.fromCacheJson(Map<String, dynamic>.from(item)),
          )
          .toList(growable: false),
    );
  }

  List<Map<String, dynamic>> toJson() =>
      meals.map((MealModel meal) => meal.toJson()).toList(growable: false);
}
