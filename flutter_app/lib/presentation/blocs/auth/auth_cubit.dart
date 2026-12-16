import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/errors/app_exception.dart';
import '../../../domain/entities/app_user.dart';
import '../../../domain/usecases/sign_in_usecase.dart';
import '../../../domain/usecases/sign_out_usecase.dart';
import '../../../domain/usecases/sign_up_usecase.dart';
import '../../../domain/usecases/watch_auth_state_usecase.dart';
import 'auth_state.dart';

/// Owns the authentication state for the whole app.
///
/// It subscribes to Firebase's auth stream once, so a session survives an app
/// restart without the UI asking for credentials again.
class AuthCubit extends Cubit<AuthState> {
  AuthCubit({
    required SignInUseCase signIn,
    required SignUpUseCase signUp,
    required SignOutUseCase signOut,
    required WatchAuthStateUseCase watchAuthState,
  }) : _signIn = signIn,
       _signUp = signUp,
       _signOut = signOut,
       super(const AuthState()) {
    _subscription = watchAuthState().listen(_onAuthStateChanged);
  }

  final SignInUseCase _signIn;
  final SignUpUseCase _signUp;
  final SignOutUseCase _signOut;
  late final StreamSubscription<AppUser?> _subscription;

  Future<void> signIn({required String email, required String password}) async {
    emit(state.copyWith(status: AuthStatus.loading, clearError: true));
    try {
      final AppUser user = await _signIn(email: email, password: password);
      emit(AuthState(status: AuthStatus.authenticated, user: user));
    } on AppException catch (error) {
      emit(
        AuthState(
          status: AuthStatus.failure,
          errorType: error.type,
          errorCode: error.message,
        ),
      );
    }
  }

  Future<void> signUp({
    required String fullName,
    required String email,
    required String password,
  }) async {
    emit(state.copyWith(status: AuthStatus.loading, clearError: true));
    try {
      final AppUser user = await _signUp(
        fullName: fullName,
        email: email,
        password: password,
      );
      emit(AuthState(status: AuthStatus.authenticated, user: user));
    } on AppException catch (error) {
      emit(
        AuthState(
          status: AuthStatus.failure,
          errorType: error.type,
          errorCode: error.message,
        ),
      );
    }
  }

  /// Lets the app be explored before Firebase is configured.
  void continueAsGuest() {
    emit(
      const AuthState(
        status: AuthStatus.authenticated,
        user: AppUser(uid: 'guest', email: '', displayName: ''),
        isGuest: true,
      ),
    );
  }

  Future<void> signOut() async {
    if (state.isGuest) {
      emit(const AuthState(status: AuthStatus.unauthenticated));
      return;
    }
    await _signOut();
    emit(const AuthState(status: AuthStatus.unauthenticated));
  }

  void clearError() {
    if (state.status == AuthStatus.failure) {
      emit(
        state.copyWith(status: AuthStatus.unauthenticated, clearError: true),
      );
    }
  }

  void _onAuthStateChanged(AppUser? user) {
    if (user != null) {
      emit(AuthState(status: AuthStatus.authenticated, user: user));
      return;
    }
    if (state.status == AuthStatus.loading || state.isGuest) {
      return;
    }
    emit(const AuthState(status: AuthStatus.unauthenticated));
  }

  @override
  Future<void> close() async {
    await _subscription.cancel();
    return super.close();
  }
}
