import '../../../core/errors/app_error_type.dart';
import '../../../l10n/generated/app_localizations.dart';
import 'auth_state.dart';

/// Turns a failed [AuthState] into a sentence the user can act on.
///
/// Firebase error codes are kept in the state (not in the UI) so the message
/// can be produced in the language the user is reading.
class AuthErrorMapper {
  const AuthErrorMapper._();

  static String message(AppLocalizations l10n, AuthState state) {
    switch (state.errorType) {
      case AppErrorType.firebaseNotConfigured:
        return l10n.errorFirebaseNotConfigured;
      case AppErrorType.network:
        return l10n.errorNetwork;
      case AppErrorType.timeout:
        return l10n.errorTimeout;
      case AppErrorType.auth:
        return _authMessage(l10n, state.errorCode);
      case AppErrorType.server:
      case AppErrorType.cacheEmpty:
      case AppErrorType.unknown:
      case null:
        return l10n.errorUnknown;
    }
  }

  static String _authMessage(AppLocalizations l10n, String? code) {
    switch (code) {
      case 'wrong-password':
      case 'invalid-credential':
        return l10n.authWrongPassword;
      case 'user-not-found':
        return l10n.authInvalidEmail;
      case 'email-already-in-use':
        return l10n.authEmailInUse;
      case 'weak-password':
        return l10n.authWeakPassword;
      case 'too-many-requests':
        return l10n.authTooManyRequests;
      case 'user-disabled':
        return l10n.authUserDisabled;
      default:
        return l10n.errorUnknown;
    }
  }
}
