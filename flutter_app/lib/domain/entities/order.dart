import 'package:equatable/equatable.dart';

import 'order_item.dart';

/// A placed order.
class Order extends Equatable {
  const Order({
    required this.id,
    required this.items,
    required this.subtotal,
    required this.deliveryFee,
    required this.total,
    required this.paymentMethodId,
    required this.placedAt,
  });

  final String id;
  final List<OrderItem> items;
  final double subtotal;
  final double deliveryFee;
  final double total;
  final String paymentMethodId;
  final DateTime placedAt;

  int get itemCount =>
      items.fold<int>(0, (int sum, OrderItem item) => sum + item.quantity);

  @override
  List<Object?> get props => <Object?>[
    id,
    items,
    subtotal,
    deliveryFee,
    total,
    paymentMethodId,
    placedAt,
  ];
}
