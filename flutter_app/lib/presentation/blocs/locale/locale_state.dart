import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';

/// The language the app is currently rendered in.
class LocaleState extends Equatable {
  const LocaleState(this.locale);

  final Locale locale;

  bool get isArabic => locale.languageCode == 'ar';

  @override
  List<Object?> get props => <Object?>[locale.languageCode];
}
