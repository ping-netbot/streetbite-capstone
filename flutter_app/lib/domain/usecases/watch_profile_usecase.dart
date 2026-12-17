import '../entities/app_user.dart';
import '../repositories/profile_repository.dart';

/// Streams the Firestore profile document for the signed-in user.
class WatchProfileUseCase {
  const WatchProfileUseCase(this._repository);

  final ProfileRepository _repository;

  Stream<AppUser> call(String uid) => _repository.watchProfile(uid);
}
