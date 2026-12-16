import 'package:equatable/equatable.dart';

import 'meal.dart';

/// One line in the cart: a meal plus how many of it the user wants.
class CartItem extends Equatable {
  const CartItem({
    required this.meal,
    required this.unitPrice,
    this.quantity = 1,
  });

  final Meal meal;
  final double unitPrice;
  final int quantity;

  double get lineTotal => unitPrice * quantity;

  CartItem copyWith({int? quantity}) => CartItem(
    meal: meal,
    unitPrice: unitPrice,
    quantity: quantity ?? this.quantity,
  );

  @override
  List<Object?> get props => <Object?>[meal.id, unitPrice, quantity];
}
