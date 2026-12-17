import 'package:equatable/equatable.dart';

/// A meal as the rest of the app understands it.
///
/// The data layer maps TheMealDB JSON into this entity so no JSON key ever
/// leaks into the presentation layer.
class Meal extends Equatable {
  const Meal({
    required this.id,
    required this.name,
    required this.category,
    required this.area,
    required this.thumbnailUrl,
    required this.instructions,
  });

  final String id;
  final String name;
  final String category;
  final String area;
  final String thumbnailUrl;
  final String instructions;

  /// First letter of the category, used for the coloured category badge.
  String get categoryInitial =>
      category.isEmpty ? '?' : category.substring(0, 1).toUpperCase();

  @override
  List<Object?> get props => <Object?>[id, name, category, area, thumbnailUrl];
}
