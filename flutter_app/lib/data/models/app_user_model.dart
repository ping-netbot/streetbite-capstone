import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/app_user.dart';
import 'app_user_builder.dart';

/// Data-layer representation of the Firestore `users/{uid}` document.
class AppUserModel extends AppUser {
  const AppUserModel({
    required super.uid,
    required super.email,
    required super.displayName,
    super.photoBase64,
    super.memberSince,
  });

  /// Design pattern: Builder - a Firestore document has optional fields, so
  /// the model is assembled step by step and validated once in `build()`.
  factory AppUserModel.fromJson(Map<String, dynamic> json, {String uid = ''}) {
    return AppUserBuilder()
        .withUid(uid.isNotEmpty ? uid : (json['uid'] as String? ?? ''))
        .withEmail(json['email'] as String? ?? '')
        .withDisplayName(json['displayName'] as String? ?? '')
        .withPhoto(json['photoBase64'] as String?)
        .withMemberSince(_date(json['createdAt']))
        .build();
  }

  factory AppUserModel.fromEntity(AppUser user) {
    return AppUserModel(
      uid: user.uid,
      email: user.email,
      displayName: user.displayName,
      photoBase64: user.photoBase64,
      memberSince: user.memberSince,
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
    'uid': uid,
    'email': email,
    'displayName': displayName,
    'photoBase64': photoBase64,
    'createdAt': memberSince,
  };

  static DateTime? _date(Object? value) {
    if (value is Timestamp) {
      return value.toDate();
    }
    if (value is DateTime) {
      return value;
    }
    if (value is String) {
      return DateTime.tryParse(value);
    }
    return null;
  }
}
