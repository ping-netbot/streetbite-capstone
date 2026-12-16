import 'dart:convert';

import '../../core/errors/app_error_type.dart';
import '../../core/errors/app_exception.dart';
import '../../core/services/preferences_service.dart';
import '../models/meal_list_model.dart';
import '../models/meal_model.dart';
import 'meal_data_source.dart';

/// Reads and writes the menu cached in shared_preferences.
class MealLocalDataSource implements MealDataSource {
  const MealLocalDataSource(this._preferences);

  final PreferencesService _preferences;

  @override
  Future<List<MealModel>> fetchMeals() async {
    final String? raw = _preferences.readMealsCache();
    if (raw == null || raw.isEmpty) {
      throw const AppException(AppErrorType.cacheEmpty);
    }
    try {
      final Object? decoded = jsonDecode(raw);
      if (decoded is! List<Object?>) {
        throw const AppException(AppErrorType.cacheEmpty);
      }
      return MealListModel.fromCacheJson(decoded).meals;
    } on FormatException {
      throw const AppException(AppErrorType.cacheEmpty);
    }
  }

  Future<void> saveMeals(List<MealModel> meals) async {
    final String payload = jsonEncode(MealListModel(meals).toJson());
    await _preferences.writeMealsCache(payload);
  }
}
