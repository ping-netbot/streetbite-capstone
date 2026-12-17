import 'package:equatable/equatable.dart';

/// Events accepted by [ThemeBloc].
abstract class ThemeEvent extends Equatable {
  const ThemeEvent();

  @override
  List<Object?> get props => <Object?>[];
}

/// Flips between light and dark mode.
class ThemeToggled extends ThemeEvent {
  const ThemeToggled();
}
