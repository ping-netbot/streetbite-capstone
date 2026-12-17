import 'package:equatable/equatable.dart';

import '../../../core/app_constants.dart';
import '../../../core/errors/app_error_type.dart';
import '../../../domain/entities/meal.dart';

/// Loading status of the home menu.
enum MealsStatus { initial, loading, loaded, failure }

/// Everything the home screen renders, derived from one list of meals.
class MealsState extends Equatable {
  const MealsState({
    this.status = MealsStatus.initial,
    this.meals = const <Meal>[],
    this.query = '',
    this.isFromCache = false,
    this.errorType,
  });

  final MealsStatus status;
  final List<Meal> meals;
  final String query;

  /// True when the list came from shared_preferences instead of the API.
  final bool isFromCache;

  final AppErrorType? errorType;

  List<Meal> get featured =>
      meals.take(AppConstants.featuredCount).toList(growable: false);

  List<Meal> get hotOffers => meals
      .skip(AppConstants.featuredCount)
      .take(AppConstants.hotOfferCount)
      .toList(growable: false);

  List<Meal> get visibleMeals {
    if (query.trim().isEmpty) {
      return meals;
    }
    final String needle = query.trim().toLowerCase();
    return meals
        .where(
          (Meal meal) =>
              meal.name.toLowerCase().contains(needle) ||
              meal.category.toLowerCase().contains(needle) ||
              meal.area.toLowerCase().contains(needle),
        )
        .toList(growable: false);
  }

  bool get isSearching => query.trim().isNotEmpty;

  MealsState copyWith({
    MealsStatus? status,
    List<Meal>? meals,
    String? query,
    bool? isFromCache,
    AppErrorType? errorType,
    bool clearError = false,
  }) {
    return MealsState(
      status: status ?? this.status,
      meals: meals ?? this.meals,
      query: query ?? this.query,
      isFromCache: isFromCache ?? this.isFromCache,
      errorType: clearError ? null : (errorType ?? this.errorType),
    );
  }

  @override
  List<Object?> get props => <Object?>[
    status,
    meals,
    query,
    isFromCache,
    errorType,
  ];
}
