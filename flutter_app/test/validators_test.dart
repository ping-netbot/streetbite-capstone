import 'package:flutter_test/flutter_test.dart';
import 'package:streetbite/core/utils/validators.dart';
import 'package:streetbite/l10n/generated/app_localizations_en.dart';

void main() {
  final AppLocalizationsEn l10n = AppLocalizationsEn();

  group('full name', () {
    test('rejects an empty name', () {
      expect(Validators.fullName('', l10n), l10n.validationNameRequired);
    });

    test('rejects a name starting with a lower-case letter', () {
      expect(Validators.fullName('amr', l10n), l10n.validationNameCapital);
    });

    test('accepts a capitalised full name', () {
      expect(Validators.fullName('Amr Elsherif', l10n), isNull);
    });
  });

  group('email', () {
    test('rejects an empty email', () {
      expect(Validators.email('', l10n), l10n.validationEmailRequired);
    });

    test('rejects a malformed email', () {
      expect(Validators.email('amr@', l10n), l10n.validationEmailInvalid);
    });

    test('accepts a valid email', () {
      expect(Validators.email('amrelsherif.eng@gmail.com', l10n), isNull);
    });
  });

  group('password', () {
    test('rejects a short password', () {
      expect(Validators.password('123', l10n), l10n.validationPasswordShort);
    });

    test('rejects a mismatched confirmation', () {
      expect(
        Validators.confirmPassword('abcdef', 'abcdeg', l10n),
        l10n.validationPasswordsMismatch,
      );
    });

    test('accepts a matching confirmation', () {
      expect(Validators.confirmPassword('abcdef', 'abcdef', l10n), isNull);
    });
  });
}
