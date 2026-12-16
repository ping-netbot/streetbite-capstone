import 'package:equatable/equatable.dart';

import '../../../core/errors/app_error_type.dart';
import '../../../domain/entities/order.dart';

enum OrdersStatus { initial, loading, loaded, failure }

/// The signed-in user's order history, kept live from Firestore.
class OrdersState extends Equatable {
  const OrdersState({
    this.status = OrdersStatus.initial,
    this.orders = const <Order>[],
    this.errorType,
  });

  final OrdersStatus status;
  final List<Order> orders;
  final AppErrorType? errorType;

  @override
  List<Object?> get props => <Object?>[status, orders, errorType];
}
