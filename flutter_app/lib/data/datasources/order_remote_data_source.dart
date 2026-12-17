import 'package:cloud_firestore/cloud_firestore.dart' hide Order;

import '../../core/errors/app_error_type.dart';
import '../../core/errors/app_exception.dart';
import '../../core/services/firebase_bootstrap.dart';
import '../../core/services/firestore_service.dart';
import '../../domain/entities/order.dart';
import '../models/order_model.dart';

/// Orders live in `users/{uid}/orders/{orderId}`.
class OrderRemoteDataSource {
  OrderRemoteDataSource(this._firestore);

  final FirestoreService _firestore;

  Future<void> placeOrder(String uid, Order order) async {
    _ensureConfigured();
    final OrderModel model = OrderModel.fromEntity(order);
    try {
      await _firestore.orders(uid).doc(order.id).set(<String, dynamic>{
        ...model.toJson(),
        'createdAt': FieldValue.serverTimestamp(),
      });
    } on FirebaseException catch (error) {
      throw AppException(AppErrorType.server, message: error.code);
    }
  }

  Stream<List<Order>> watchOrders(String uid) async* {
    _ensureConfigured();
    yield* _firestore
        .orders(uid)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (QuerySnapshot<Map<String, dynamic>> snapshot) => snapshot.docs
              .map(
                (QueryDocumentSnapshot<Map<String, dynamic>> doc) =>
                    OrderModel.fromJson(doc.data(), id: doc.id),
              )
              .toList(growable: false),
        );
  }

  void _ensureConfigured() {
    if (!FirebaseBootstrap.isReady) {
      throw const AppException(AppErrorType.firebaseNotConfigured);
    }
  }
}
