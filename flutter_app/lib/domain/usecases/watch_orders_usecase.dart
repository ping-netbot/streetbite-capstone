import '../entities/order.dart';
import '../repositories/order_repository.dart';

/// Streams the signed-in user's order history.
class WatchOrdersUseCase {
  const WatchOrdersUseCase(this._repository);

  final OrderRepository _repository;

  Stream<List<Order>> call(String uid) => _repository.watchOrders(uid);
}
