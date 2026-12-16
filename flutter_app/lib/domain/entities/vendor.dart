import 'package:equatable/equatable.dart';

/// A street-food vendor shown on the map.
class Vendor extends Equatable {
  const Vendor({
    required this.id,
    required this.name,
    required this.cuisine,
    required this.rating,
    required this.city,
    required this.latitude,
    required this.longitude,
  });

  final String id;
  final String name;
  final String cuisine;
  final double rating;
  final String city;
  final double latitude;
  final double longitude;

  @override
  List<Object?> get props => <Object?>[id, name, cuisine, rating, city];
}
