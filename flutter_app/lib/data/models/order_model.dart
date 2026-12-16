import 'package:cloud_firestore/cloud_firestore.dart' hide Order;

import '../../domain/entities/order.dart';
import '../../domain/entities/order_item.dart';
import 'order_item_model.dart';

/// Firestore shape of the `users/{uid}/orders/{orderId}` document.
class OrderModel extends Order {
  const OrderModel({
    required super.id,
    required super.items,
    required super.subtotal,
    required super.deliveryFee,
    required super.total,
    required super.paymentMethodId,
    required super.placedAt,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json, {String id = ''}) {
    final Object? rawItems = json['items'];
    final List<OrderItem> items = rawItems is List
        ? rawItems
              .whereType<Map<Object?, Object?>>()
              .map(
                (Map<Object?, Object?> item) =>
                    OrderItemModel.fromJson(Map<String, dynamic>.from(item)),
              )
              .toList(growable: false)
        : <OrderItem>[];
    return OrderModel(
      id: id.isNotEmpty ? id : (json['id'] as String? ?? ''),
      items: items,
      subtotal: (json['subtotal'] as num?)?.toDouble() ?? 0,
      deliveryFee: (json['deliveryFee'] as num?)?.toDouble() ?? 0,
      total: (json['total'] as num?)?.toDouble() ?? 0,
      paymentMethodId: json['paymentMethodId'] as String? ?? 'cash',
      placedAt: OrderItemModel.date(json['placedAt']) ?? DateTime.now(),
    );
  }

  factory OrderModel.fromEntity(Order order) {
    return OrderModel(
      id: order.id,
      items: order.items
          .map((OrderItem item) => OrderItemModel.fromEntity(item))
          .toList(growable: false),
      subtotal: order.subtotal,
      deliveryFee: order.deliveryFee,
      total: order.total,
      paymentMethodId: order.paymentMethodId,
      placedAt: order.placedAt,
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
    'id': id,
    'items': items
        .map((OrderItem item) => OrderItemModel.fromEntity(item).toJson())
        .toList(growable: false),
    'subtotal': subtotal,
    'deliveryFee': deliveryFee,
    'total': total,
    'paymentMethodId': paymentMethodId,
    'placedAt': Timestamp.fromDate(placedAt),
  };
}
