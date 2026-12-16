import 'package:equatable/equatable.dart';

/// A frozen copy of a cart line, stored with the order so later menu changes
/// never rewrite history.
class OrderItem extends Equatable {
  const OrderItem({
    required this.mealId,
    required this.name,
    required this.thumbnailUrl,
    required this.unitPrice,
    required this.quantity,
  });

  final String mealId;
  final String name;
  final String thumbnailUrl;
  final double unitPrice;
  final int quantity;

  double get lineTotal => unitPrice * quantity;

  @override
  List<Object?> get props => <Object?>[mealId, name, unitPrice, quantity];
}
