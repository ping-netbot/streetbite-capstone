import 'package:equatable/equatable.dart';

import '../../../core/errors/app_error_type.dart';
import '../../../domain/entities/meal.dart';

enum FavouritesStatus { initial, loading, loaded, failure }

/// The signed-in user's favourites, kept live from Firestore.
class FavouritesState extends Equatable {
  const FavouritesState({
    this.status = FavouritesStatus.initial,
    this.meals = const <Meal>[],
    this.errorType,
  });

  final FavouritesStatus status;
  final List<Meal> meals;
  final AppErrorType? errorType;

  bool contains(String mealId) => meals.any((Meal meal) => meal.id == mealId);

  FavouritesState copyWith({
    FavouritesStatus? status,
    List<Meal>? meals,
    AppErrorType? errorType,
    bool clearError = false,
  }) {
    return FavouritesState(
      status: status ?? this.status,
      meals: meals ?? this.meals,
      errorType: clearError ? null : (errorType ?? this.errorType),
    );
  }

  @override
  List<Object?> get props => <Object?>[status, meals, errorType];
}
