import '../../l10n/generated/app_localizations.dart';

/// Form validation shared by the login and sign-up screens.
class Validators {
  const Validators._();

  static final RegExp _emailPattern = RegExp(r'^[\w.+-]+@[\w-]+\.[\w.-]+$');

  static String? fullName(String? value, AppLocalizations l10n) {
    final String name = (value ?? '').trim();
    if (name.isEmpty) {
      return l10n.validationNameRequired;
    }
    if (name.length < 2) {
      return l10n.validationNameRequired;
    }
    final String firstLetter = name.substring(0, 1);
    if (firstLetter != firstLetter.toUpperCase()) {
      return l10n.validationNameCapital;
    }
    return null;
  }

  static String? email(String? value, AppLocalizations l10n) {
    final String email = (value ?? '').trim();
    if (email.isEmpty) {
      return l10n.validationEmailRequired;
    }
    if (!_emailPattern.hasMatch(email)) {
      return l10n.validationEmailInvalid;
    }
    return null;
  }

  static String? password(String? value, AppLocalizations l10n) {
    final String password = value ?? '';
    if (password.isEmpty) {
      return l10n.validationPasswordRequired;
    }
    if (password.length < 6) {
      return l10n.validationPasswordShort;
    }
    return null;
  }

  static String? confirmPassword(
    String? value,
    String? password,
    AppLocalizations l10n,
  ) {
    final String confirmation = value ?? '';
    if (confirmation.isEmpty) {
      return l10n.validationConfirmRequired;
    }
    if (confirmation != password) {
      return l10n.validationPasswordsMismatch;
    }
    return null;
  }
}
