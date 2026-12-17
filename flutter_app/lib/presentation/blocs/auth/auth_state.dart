import 'package:equatable/equatable.dart';

import '../../../core/errors/app_error_type.dart';
import '../../../domain/entities/app_user.dart';

/// Where the authentication flow currently stands.
enum AuthStatus { unknown, loading, authenticated, unauthenticated, failure }

class AuthState extends Equatable {
  const AuthState({
    this.status = AuthStatus.unknown,
    this.user,
    this.errorType,
    this.errorCode,
    this.isGuest = false,
  });

  final AuthStatus status;
  final AppUser? user;

  /// Set when the failure came from the network or from Firebase setup.
  final AppErrorType? errorType;

  /// Firebase's own error code, mapped to a message by the UI.
  final String? errorCode;

  /// True when the user is browsing without an account.
  final bool isGuest;

  bool get isAuthenticated =>
      status == AuthStatus.authenticated && user != null;

  AuthState copyWith({
    AuthStatus? status,
    AppUser? user,
    AppErrorType? errorType,
    String? errorCode,
    bool? isGuest,
    bool clearError = false,
  }) {
    return AuthState(
      status: status ?? this.status,
      user: user ?? this.user,
      errorType: clearError ? null : (errorType ?? this.errorType),
      errorCode: clearError ? null : (errorCode ?? this.errorCode),
      isGuest: isGuest ?? this.isGuest,
    );
  }

  @override
  List<Object?> get props => <Object?>[
    status,
    user,
    errorType,
    errorCode,
    isGuest,
  ];
}
