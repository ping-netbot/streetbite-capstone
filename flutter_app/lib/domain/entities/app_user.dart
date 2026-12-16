import 'package:equatable/equatable.dart';

/// The signed-in user, independent of Firebase's own User class.
class AppUser extends Equatable {
  const AppUser({
    required this.uid,
    required this.email,
    required this.displayName,
    this.photoBase64,
    this.memberSince,
  });

  final String uid;
  final String email;
  final String displayName;

  /// Profile photo stored in Firestore as a base64 string.
  final String? photoBase64;

  final DateTime? memberSince;

  String get initials {
    final String name = displayName.trim();
    if (name.isEmpty) {
      return '?';
    }
    final List<String> parts = name.split(RegExp(r'\s+'));
    if (parts.length == 1) {
      return parts.first.substring(0, 1).toUpperCase();
    }
    return (parts.first.substring(0, 1) + parts.last.substring(0, 1))
        .toUpperCase();
  }

  AppUser copyWith({
    String? displayName,
    String? photoBase64,
    DateTime? memberSince,
  }) {
    return AppUser(
      uid: uid,
      email: email,
      displayName: displayName ?? this.displayName,
      photoBase64: photoBase64 ?? this.photoBase64,
      memberSince: memberSince ?? this.memberSince,
    );
  }

  @override
  List<Object?> get props => <Object?>[
    uid,
    email,
    displayName,
    photoBase64,
    memberSince,
  ];
}
