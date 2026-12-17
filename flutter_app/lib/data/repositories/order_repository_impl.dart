import '../../domain/entities/order.dart';
import '../../domain/repositories/order_repository.dart';
import '../datasources/order_remote_data_source.dart';

/// Implementation of [OrderRepository] backed by Firestore.
class OrderRepositoryImpl implements OrderRepository {
  const OrderRepositoryImpl(this._remote);

  final OrderRemoteDataSource _remote;

  @override
  Future<void> placeOrder(String uid, Order order) =>
      _remote.placeOrder(uid, order);

  @override
  Stream<List<Order>> watchOrders(String uid) => _remote.watchOrders(uid);
}
