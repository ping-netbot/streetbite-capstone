import 'package:equatable/equatable.dart';

/// Events accepted by [MealsBloc].
abstract class MealsEvent extends Equatable {
  const MealsEvent();

  @override
  List<Object?> get props => <Object?>[];
}

/// First load: show the cached menu, then refresh from the API.
class MealsRequested extends MealsEvent {
  const MealsRequested();
}

/// Pull-to-refresh from the user.
class MealsRefreshRequested extends MealsEvent {
  const MealsRefreshRequested();
}

/// The search field changed.
class MealsSearchChanged extends MealsEvent {
  const MealsSearchChanged(this.query);

  final String query;

  @override
  List<Object?> get props => <Object?>[query];
}
