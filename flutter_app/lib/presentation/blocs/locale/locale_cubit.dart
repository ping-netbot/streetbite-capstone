import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/services/preferences_service.dart';
import 'locale_state.dart';

/// Holds the runtime language selection and persists it.
class LocaleCubit extends Cubit<LocaleState> {
  LocaleCubit(this._preferences)
    : super(
        LocaleState(Locale(_preferences.languageCode == 'ar' ? 'ar' : 'en')),
      );

  final PreferencesService _preferences;

  Future<void> toggle() async {
    final String next = state.isArabic ? 'en' : 'ar';
    emit(LocaleState(Locale(next)));
    await _preferences.setLanguageCode(next);
  }
}
