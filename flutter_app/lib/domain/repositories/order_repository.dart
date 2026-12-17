import '../entities/order.dart';

/// Contract for placing and reading orders.
abstract interface class OrderRepository {
  Future<void> placeOrder(String uid, Order order);

  Stream<List<Order>> watchOrders(String uid);
}
