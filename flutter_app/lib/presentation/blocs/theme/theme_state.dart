import 'package:equatable/equatable.dart';

/// Current brightness selection.
class ThemeState extends Equatable {
  const ThemeState({required this.isDark});

  final bool isDark;

  @override
  List<Object?> get props => <Object?>[isDark];
}
