import 'package:equatable/equatable.dart';

import '../../../core/app_constants.dart';
import '../../../domain/entities/cart_item.dart';

/// The cart contents plus the money rules derived from them.
class CartState extends Equatable {
  const CartState({this.items = const <CartItem>[]});

  final List<CartItem> items;

  bool get isEmpty => items.isEmpty;

  int get itemCount =>
      items.fold<int>(0, (int sum, CartItem item) => sum + item.quantity);

  double get subtotal => items.fold<double>(
    0,
    (double sum, CartItem item) => sum + item.lineTotal,
  );

  double get deliveryFee {
    if (items.isEmpty || subtotal >= AppConstants.freeDeliveryThreshold) {
      return 0;
    }
    return AppConstants.deliveryFee;
  }

  double get total => subtotal + deliveryFee;

  bool contains(String mealId) =>
      items.any((CartItem item) => item.meal.id == mealId);

  CartState copyWith({List<CartItem>? items}) =>
      CartState(items: items ?? this.items);

  @override
  List<Object?> get props => <Object?>[items];
}
