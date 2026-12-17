import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/errors/app_exception.dart';
import '../../../domain/entities/meal.dart';
import '../../../domain/usecases/get_cached_meals_usecase.dart';
import '../../../domain/usecases/get_meals_usecase.dart';
import 'meals_event.dart';
import 'meals_state.dart';

/// Loads the menu and keeps the search query.
///
/// The cached list is emitted first so a returning user sees food instantly,
/// then the live API result replaces it. If the API fails the cached menu stays
/// on screen with a notice instead of an empty error page.
class MealsBloc extends Bloc<MealsEvent, MealsState> {
  MealsBloc({
    required GetMealsUseCase getMeals,
    required GetCachedMealsUseCase getCachedMeals,
  }) : _getMeals = getMeals,
       _getCachedMeals = getCachedMeals,
       super(const MealsState()) {
    on<MealsRequested>(_onRequested);
    on<MealsRefreshRequested>(_onRefreshRequested);
    on<MealsSearchChanged>(_onSearchChanged);
  }

  final GetMealsUseCase _getMeals;
  final GetCachedMealsUseCase _getCachedMeals;

  Future<void> _onRequested(
    MealsRequested event,
    Emitter<MealsState> emit,
  ) async {
    emit(state.copyWith(status: MealsStatus.loading, clearError: true));
    await _load(emit);
  }

  Future<void> _onRefreshRequested(
    MealsRefreshRequested event,
    Emitter<MealsState> emit,
  ) async {
    await _load(emit, forceRefresh: true);
  }

  void _onSearchChanged(MealsSearchChanged event, Emitter<MealsState> emit) {
    emit(state.copyWith(query: event.query));
  }

  Future<void> _load(
    Emitter<MealsState> emit, {
    bool forceRefresh = false,
  }) async {
    if (state.meals.isEmpty) {
      try {
        final List<Meal> cached = await _getCachedMeals();
        if (cached.isNotEmpty) {
          emit(
            state.copyWith(
              status: MealsStatus.loaded,
              meals: cached,
              isFromCache: true,
            ),
          );
        }
      } on AppException {
        // No cache yet: the network result below is the only option.
      }
    }

    try {
      final List<Meal> meals = await _getMeals(forceRefresh: forceRefresh);
      if (meals.isEmpty) {
        emit(state.copyWith(status: MealsStatus.loaded, isFromCache: false));
        return;
      }
      emit(
        state.copyWith(
          status: MealsStatus.loaded,
          meals: meals,
          isFromCache: false,
          clearError: true,
        ),
      );
    } on AppException catch (error) {
      if (state.meals.isNotEmpty) {
        emit(state.copyWith(status: MealsStatus.loaded, isFromCache: true));
        return;
      }
      emit(state.copyWith(status: MealsStatus.failure, errorType: error.type));
    }
  }
}
