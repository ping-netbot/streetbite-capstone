import 'app_user_model.dart';

/// Design pattern: Builder.
///
/// The user document grows over time (photo, member date, preferences), so the
/// model is assembled through explicit steps instead of a nine-argument
/// constructor. `build()` is the single place that enforces what is required.
class AppUserBuilder {
  String? _uid;
  String? _email;
  String? _displayName;
  String? _photoBase64;
  DateTime? _memberSince;

  AppUserBuilder withUid(String value) {
    _uid = value;
    return this;
  }

  AppUserBuilder withEmail(String value) {
    _email = value;
    return this;
  }

  AppUserBuilder withDisplayName(String value) {
    _displayName = value;
    return this;
  }

  AppUserBuilder withPhoto(String? value) {
    _photoBase64 = value;
    return this;
  }

  AppUserBuilder withMemberSince(DateTime? value) {
    _memberSince = value;
    return this;
  }

  AppUserModel build() {
    assert((_uid ?? '').isNotEmpty, 'A user document needs a uid');
    return AppUserModel(
      uid: _uid ?? '',
      email: _email ?? '',
      displayName: (_displayName ?? '').trim(),
      photoBase64: _photoBase64,
      memberSince: _memberSince,
    );
  }
}
