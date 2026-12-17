import '../entities/order.dart';
import '../repositories/order_repository.dart';

/// Writes a placed order to Firestore.
class PlaceOrderUseCase {
  const PlaceOrderUseCase(this._repository);

  final OrderRepository _repository;

  Future<void> call(String uid, Order order) =>
      _repository.placeOrder(uid, order);
}
