import 'meal_data_source.dart';
import 'meal_local_data_source.dart';
import 'meal_remote_data_source.dart';
import 'meal_source.dart';

/// Design pattern: Factory.
///
/// The repository asks the factory for a source and never decides itself
/// whether a meal comes from the network or from the cache. Adding a third
/// source later means changing this class only.
class MealDataSourceFactory {
  const MealDataSourceFactory({
    required MealRemoteDataSource remote,
    required MealLocalDataSource cache,
  }) : _remote = remote,
       _cache = cache;

  final MealRemoteDataSource _remote;
  final MealLocalDataSource _cache;

  MealDataSource create(MealSource source) {
    switch (source) {
      case MealSource.remote:
        return _remote;
      case MealSource.cache:
        return _cache;
    }
  }
}
