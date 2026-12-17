import '../entities/app_user.dart';
import '../repositories/auth_repository.dart';

/// Emits the persisted authentication state, including across app restarts.
class WatchAuthStateUseCase {
  const WatchAuthStateUseCase(this._repository);

  final AuthRepository _repository;

  Stream<AppUser?> call() => _repository.authStateChanges();
}
