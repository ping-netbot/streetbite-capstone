import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/services/preferences_service.dart';
import 'theme_event.dart';
import 'theme_state.dart';

/// Owns the light/dark preference and persists it.
class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  ThemeBloc(this._preferences)
    : super(ThemeState(isDark: _preferences.isDarkMode)) {
    on<ThemeToggled>(_onToggled);
  }

  final PreferencesService _preferences;

  Future<void> _onToggled(ThemeToggled event, Emitter<ThemeState> emit) async {
    final bool next = !state.isDark;
    emit(ThemeState(isDark: next));
    await _preferences.setDarkMode(next);
  }
}
