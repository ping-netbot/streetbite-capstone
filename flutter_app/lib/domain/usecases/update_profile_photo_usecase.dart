import '../repositories/profile_repository.dart';

/// Stores a new profile photo (base64) on the user document.
class UpdateProfilePhotoUseCase {
  const UpdateProfilePhotoUseCase(this._repository);

  final ProfileRepository _repository;

  Future<void> call({required String uid, required String base64Photo}) =>
      _repository.updatePhoto(uid, base64Photo);
}
