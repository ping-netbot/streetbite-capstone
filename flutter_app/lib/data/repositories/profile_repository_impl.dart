import '../../domain/entities/app_user.dart';
import '../../domain/repositories/profile_repository.dart';
import '../datasources/profile_remote_data_source.dart';

/// Implementation of [ProfileRepository] backed by Firestore.
class ProfileRepositoryImpl implements ProfileRepository {
  const ProfileRepositoryImpl(this._remote);

  final ProfileRemoteDataSource _remote;

  @override
  Stream<AppUser> watchProfile(String uid) => _remote.watchProfile(uid);

  @override
  Future<void> updatePhoto(String uid, String base64Photo) =>
      _remote.updatePhoto(uid, base64Photo);
}
