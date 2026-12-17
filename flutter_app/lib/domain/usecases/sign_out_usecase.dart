import '../repositories/auth_repository.dart';

/// Signs the current user out.
class SignOutUseCase {
  const SignOutUseCase(this._repository);

  final AuthRepository _repository;

  Future<void> call() => _repository.signOut();
}
