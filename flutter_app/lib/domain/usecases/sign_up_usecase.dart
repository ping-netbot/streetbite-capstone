import '../entities/app_user.dart';
import '../repositories/auth_repository.dart';

/// Creates an account and returns the freshly created user.
class SignUpUseCase {
  const SignUpUseCase(this._repository);

  final AuthRepository _repository;

  Future<AppUser> call({
    required String fullName,
    required String email,
    required String password,
  }) =>
      _repository.signUp(fullName: fullName, email: email, password: password);
}
