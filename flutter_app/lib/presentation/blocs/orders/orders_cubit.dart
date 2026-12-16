import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/errors/app_error_type.dart';
import '../../../core/errors/app_exception.dart';
import '../../../domain/entities/order.dart';
import '../../../domain/usecases/watch_orders_usecase.dart';
import 'orders_state.dart';

/// Streams the order history for the profile screen.
class OrdersCubit extends Cubit<OrdersState> {
  OrdersCubit({required WatchOrdersUseCase watchOrders})
    : _watchOrders = watchOrders,
      super(const OrdersState());

  final WatchOrdersUseCase _watchOrders;
  StreamSubscription<List<Order>>? _subscription;

  void start(String uid) {
    unawaited(_subscription?.cancel());
    emit(const OrdersState(status: OrdersStatus.loading));
    _subscription = _watchOrders(uid).listen(
      (List<Order> orders) =>
          emit(OrdersState(status: OrdersStatus.loaded, orders: orders)),
      onError: (Object error) => emit(
        OrdersState(
          status: OrdersStatus.failure,
          orders: state.orders,
          errorType: error is AppException ? error.type : AppErrorType.unknown,
        ),
      ),
    );
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
