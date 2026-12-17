import '../../core/errors/app_error_type.dart';
import '../../core/errors/app_exception.dart';
import '../../domain/entities/meal.dart';
import '../../domain/repositories/meal_repository.dart';
import '../datasources/meal_data_source.dart';
import '../datasources/meal_data_source_factory.dart';
import '../datasources/meal_local_data_source.dart';
import '../datasources/meal_source.dart';
import '../models/meal_model.dart';

/// Implementation of [MealRepository].
///
/// Design pattern: Factory (through [MealDataSourceFactory]) plus a graceful
/// fallback - when the network call fails the cached menu is served instead of
/// leaving the user with an empty screen.
class MealRepositoryImpl implements MealRepository {
  MealRepositoryImpl({
    required MealDataSourceFactory factory,
    required MealLocalDataSource cache,
  }) : _factory = factory,
       _cache = cache;

  final MealDataSourceFactory _factory;
  final MealLocalDataSource _cache;

  @override
  Future<List<Meal>> getMeals({bool forceRefresh = false}) async {
    final MealDataSource remote = _factory.create(MealSource.remote);
    try {
      final List<MealModel> meals = await remote.fetchMeals();
      if (meals.isNotEmpty) {
        await _cache.saveMeals(meals);
      }
      return meals;
    } on AppException catch (error) {
      if (error.type == AppErrorType.firebaseNotConfigured) {
        rethrow;
      }
      final List<Meal> cached = await getCachedMeals();
      if (cached.isNotEmpty) {
        return cached;
      }
      rethrow;
    }
  }

  @override
  Future<List<Meal>> getCachedMeals() async {
    final MealDataSource cache = _factory.create(MealSource.cache);
    return cache.fetchMeals();
  }

  @override
  Future<void> cacheMeals(List<Meal> meals) {
    return _cache.saveMeals(
      meals.map(MealModel.fromEntity).toList(growable: false),
    );
  }
}
