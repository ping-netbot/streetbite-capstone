import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/errors/app_error_type.dart';
import '../../../core/errors/app_exception.dart';
import '../../../domain/entities/meal.dart';
import '../../../domain/usecases/toggle_favourite_usecase.dart';
import '../../../domain/usecases/watch_favourites_usecase.dart';
import 'favourites_state.dart';

/// Keeps the heart icons and the favourites tab in sync with Firestore.
class FavouritesCubit extends Cubit<FavouritesState> {
  FavouritesCubit({
    required WatchFavouritesUseCase watchFavourites,
    required ToggleFavouriteUseCase toggleFavourite,
  }) : _watchFavourites = watchFavourites,
       _toggleFavourite = toggleFavourite,
       super(const FavouritesState());

  final WatchFavouritesUseCase _watchFavourites;
  final ToggleFavouriteUseCase _toggleFavourite;
  StreamSubscription<List<Meal>>? _subscription;

  void start(String uid) {
    unawaited(_subscription?.cancel());
    emit(state.copyWith(status: FavouritesStatus.loading, clearError: true));
    _subscription = _watchFavourites(uid).listen(
      (List<Meal> meals) =>
          emit(FavouritesState(status: FavouritesStatus.loaded, meals: meals)),
      onError: (Object error) => emit(
        FavouritesState(
          status: FavouritesStatus.failure,
          meals: state.meals,
          errorType: error is AppException ? error.type : AppErrorType.unknown,
        ),
      ),
    );
  }

  /// Returns true when the meal is a favourite after the toggle.
  Future<bool> toggle(String uid, Meal meal) async {
    try {
      return await _toggleFavourite(
        uid: uid,
        meal: meal,
        isFavourite: state.contains(meal.id),
      );
    } on AppException catch (error) {
      emit(state.copyWith(errorType: error.type));
      return state.contains(meal.id);
    }
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
