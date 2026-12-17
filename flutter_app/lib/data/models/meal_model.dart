import '../../domain/entities/meal.dart';

/// Data-layer representation of a meal.
///
/// TheMealDB uses `strMeal`, `strCategory`, `strArea`, `strMealThumb` and
/// `strInstructions`; the local cache uses short keys. Both shapes are parsed
/// here so nothing else in the app needs to know either one.
class MealModel extends Meal {
  const MealModel({
    required super.id,
    required super.name,
    required super.category,
    required super.area,
    required super.thumbnailUrl,
    required super.instructions,
  });

  factory MealModel.fromApiJson(Map<String, dynamic> json) {
    return MealModel(
      id: _string(json['idMeal']),
      name: _string(json['strMeal']),
      category: _string(json['strCategory']),
      area: _string(json['strArea']),
      thumbnailUrl: _string(json['strMealThumb']),
      instructions: _string(json['strInstructions']),
    );
  }

  factory MealModel.fromCacheJson(Map<String, dynamic> json) {
    return MealModel(
      id: _string(json['id']),
      name: _string(json['name']),
      category: _string(json['category']),
      area: _string(json['area']),
      thumbnailUrl: _string(json['thumbnailUrl']),
      instructions: _string(json['instructions']),
    );
  }

  factory MealModel.fromEntity(Meal meal) {
    return MealModel(
      id: meal.id,
      name: meal.name,
      category: meal.category,
      area: meal.area,
      thumbnailUrl: meal.thumbnailUrl,
      instructions: meal.instructions,
    );
  }

  /// Shape written to shared_preferences.
  Map<String, dynamic> toJson() => <String, dynamic>{
    'id': id,
    'name': name,
    'category': category,
    'area': area,
    'thumbnailUrl': thumbnailUrl,
    'instructions': instructions,
  };

  static String _string(Object? value) => value is String ? value : '';
}
