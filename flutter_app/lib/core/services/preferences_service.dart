import 'package:shared_preferences/shared_preferences.dart';

/// Thin, typed wrapper around [SharedPreferences].
///
/// Also acts as the local cache for the meal list, so the home screen can be
/// restored on the next launch without a network round trip.
class PreferencesService {
  PreferencesService._(this._preferences);

  final SharedPreferences _preferences;

  static const String _mealsKey = 'cached_meals';
  static const String _themeKey = 'theme_mode';
  static const String _languageKey = 'language_code';
  static const String _onboardingKey = 'onboarding_seen';

  static Future<PreferencesService> create() async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    return PreferencesService._(preferences);
  }

  String? readMealsCache() => _preferences.getString(_mealsKey);

  Future<bool> writeMealsCache(String json) =>
      _preferences.setString(_mealsKey, json);

  bool get isDarkMode => _preferences.getBool(_themeKey) ?? false;

  Future<bool> setDarkMode(bool value) =>
      _preferences.setBool(_themeKey, value);

  String? get languageCode => _preferences.getString(_languageKey);

  Future<bool> setLanguageCode(String value) =>
      _preferences.setString(_languageKey, value);

  bool get hasSeenOnboarding => _preferences.getBool(_onboardingKey) ?? false;

  Future<bool> setOnboardingSeen() =>
      _preferences.setBool(_onboardingKey, true);
}
