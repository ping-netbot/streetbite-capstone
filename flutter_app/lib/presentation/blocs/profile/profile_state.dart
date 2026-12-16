import 'package:equatable/equatable.dart';

import '../../../core/errors/app_error_type.dart';
import '../../../domain/entities/app_user.dart';

enum ProfileStatus { initial, loading, loaded, failure }

/// Profile document, device details and photo-save progress.
class ProfileState extends Equatable {
  const ProfileState({
    this.status = ProfileStatus.initial,
    this.user,
    this.deviceInfo = const <String, String>{},
    this.errorType,
    this.isSavingPhoto = false,
    this.photoSaved = false,
  });

  final ProfileStatus status;
  final AppUser? user;
  final Map<String, String> deviceInfo;
  final AppErrorType? errorType;
  final bool isSavingPhoto;
  final bool photoSaved;

  ProfileState copyWith({
    ProfileStatus? status,
    AppUser? user,
    Map<String, String>? deviceInfo,
    AppErrorType? errorType,
    bool? isSavingPhoto,
    bool? photoSaved,
    bool clearError = false,
  }) {
    return ProfileState(
      status: status ?? this.status,
      user: user ?? this.user,
      deviceInfo: deviceInfo ?? this.deviceInfo,
      errorType: clearError ? null : (errorType ?? this.errorType),
      isSavingPhoto: isSavingPhoto ?? this.isSavingPhoto,
      photoSaved: photoSaved ?? this.photoSaved,
    );
  }

  @override
  List<Object?> get props => <Object?>[
    status,
    user,
    deviceInfo,
    errorType,
    isSavingPhoto,
    photoSaved,
  ];
}
