import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/order_item.dart';

/// Firestore shape of one order line.
class OrderItemModel extends OrderItem {
  const OrderItemModel({
    required super.mealId,
    required super.name,
    required super.thumbnailUrl,
    required super.unitPrice,
    required super.quantity,
  });

  factory OrderItemModel.fromJson(Map<String, dynamic> json) {
    return OrderItemModel(
      mealId: json['mealId'] as String? ?? '',
      name: json['name'] as String? ?? '',
      thumbnailUrl: json['thumbnailUrl'] as String? ?? '',
      unitPrice: (json['unitPrice'] as num?)?.toDouble() ?? 0,
      quantity: (json['quantity'] as num?)?.toInt() ?? 0,
    );
  }

  factory OrderItemModel.fromEntity(OrderItem item) {
    return OrderItemModel(
      mealId: item.mealId,
      name: item.name,
      thumbnailUrl: item.thumbnailUrl,
      unitPrice: item.unitPrice,
      quantity: item.quantity,
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
    'mealId': mealId,
    'name': name,
    'thumbnailUrl': thumbnailUrl,
    'unitPrice': unitPrice,
    'quantity': quantity,
  };

  static DateTime? date(Object? value) {
    if (value is Timestamp) {
      return value.toDate();
    }
    if (value is String) {
      return DateTime.tryParse(value);
    }
    return null;
  }
}
