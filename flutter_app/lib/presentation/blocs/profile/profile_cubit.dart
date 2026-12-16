import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/errors/app_error_type.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/services/device_info_service.dart';
import '../../../domain/entities/app_user.dart';
import '../../../domain/usecases/update_profile_photo_usecase.dart';
import '../../../domain/usecases/watch_profile_usecase.dart';
import 'profile_state.dart';

/// Owns the profile screen data: the Firestore document, the device details and
/// the photo upload.
class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit({
    required WatchProfileUseCase watchProfile,
    required UpdateProfilePhotoUseCase updatePhoto,
    required DeviceInfoService deviceInfo,
  }) : _watchProfile = watchProfile,
       _updatePhoto = updatePhoto,
       _deviceInfo = deviceInfo,
       super(const ProfileState());

  final WatchProfileUseCase _watchProfile;
  final UpdateProfilePhotoUseCase _updatePhoto;
  final DeviceInfoService _deviceInfo;
  StreamSubscription<AppUser>? _subscription;

  Future<void> load(String uid) async {
    emit(state.copyWith(status: ProfileStatus.loading, clearError: true));
    final Map<String, String> device = await _deviceInfo.read();
    emit(state.copyWith(deviceInfo: device));
    unawaited(_subscription?.cancel());
    _subscription = _watchProfile(uid).listen(
      (AppUser user) =>
          emit(state.copyWith(status: ProfileStatus.loaded, user: user)),
      onError: (Object error) => emit(
        state.copyWith(
          status: ProfileStatus.failure,
          errorType: error is AppException ? error.type : AppErrorType.unknown,
        ),
      ),
    );
  }

  Future<bool> updatePhoto(String uid, Uint8List bytes) async {
    emit(state.copyWith(isSavingPhoto: true, clearError: true));
    try {
      await _updatePhoto(uid: uid, base64Photo: base64Encode(bytes));
      emit(state.copyWith(isSavingPhoto: false, photoSaved: true));
      return true;
    } on AppException catch (error) {
      emit(state.copyWith(isSavingPhoto: false, errorType: error.type));
      return false;
    }
  }

  void acknowledgePhotoSaved() => emit(state.copyWith(photoSaved: false));

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
