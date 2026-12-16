import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/app_constants.dart';
import '../../../core/errors/app_error_type.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/routing/route_names.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../core/utils/price_formatter.dart';
import '../../../domain/entities/cart_item.dart';
import '../../../domain/entities/order.dart';
import '../../../domain/entities/order_item.dart';
import '../../../domain/services/payment/payment_method.dart';
import '../../../domain/usecases/place_order_usecase.dart';
import '../../../injection.dart';
import '../../blocs/auth/auth_cubit.dart';
import '../../blocs/cart/cart_bloc.dart';
import '../../blocs/cart/cart_event.dart';
import '../../blocs/cart/cart_state.dart';
import '../../widgets/cart_item_tile.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/primary_button.dart';

/// Cart contents, payment choice and order placement.
class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  late String _paymentMethodId;
  bool _isPlacingOrder = false;
  int _lastItemCount = 0;

  List<PaymentMethod> get _paymentMethods => getIt<List<PaymentMethod>>();

  @override
  void initState() {
    super.initState();
    _paymentMethodId = _paymentMethods.first.id;
    _lastItemCount = context.read<CartBloc>().state.itemCount;
  }

  Future<void> _placeOrder(CartState state) async {
    final String uid = context.read<AuthCubit>().state.user?.uid ?? '';
    final PaymentMethod payment = _paymentMethods.firstWhere(
      (PaymentMethod method) => method.id == _paymentMethodId,
      orElse: () => _paymentMethods.first,
    );
    setState(() => _isPlacingOrder = true);
    final bool authorised = await payment.process(state.total);
    if (!authorised) {
      if (mounted) {
        setState(() => _isPlacingOrder = false);
        _showMessage(context.l10n.errorServer);
      }
      return;
    }
    final Order order = _buildOrder(state, payment);
    try {
      await getIt<PlaceOrderUseCase>()(uid, order);
      if (!mounted) {
        return;
      }
      context.read<CartBloc>().add(const ClearCart());
      _showMessage(context.l10n.orderPlaced);
      Navigator.of(context).pop();
    } on AppException catch (error) {
      if (mounted) {
        _showMessage(_errorMessage(context, error.type));
      }
    } finally {
      if (mounted) {
        setState(() => _isPlacingOrder = false);
      }
    }
  }

  Order _buildOrder(CartState state, PaymentMethod payment) {
    return Order(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      items: state.items.map(_toOrderItem).toList(growable: false),
      subtotal: state.subtotal,
      deliveryFee: state.deliveryFee,
      total: state.total,
      paymentMethodId: payment.id,
      placedAt: DateTime.now(),
    );
  }

  OrderItem _toOrderItem(CartItem item) {
    return OrderItem(
      mealId: item.meal.id,
      name: item.meal.name,
      thumbnailUrl: item.meal.thumbnailUrl,
      unitPrice: item.unitPrice,
      quantity: item.quantity,
    );
  }

  void _showMessage(String message) {
    final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(SnackBar(content: Text(message)));
  }

  String _errorMessage(BuildContext context, AppErrorType type) {
    switch (type) {
      case AppErrorType.firebaseNotConfigured:
        return context.l10n.errorFirebaseNotConfigured;
      case AppErrorType.network:
        return context.l10n.errorNetwork;
      case AppErrorType.timeout:
        return context.l10n.errorTimeout;
      case AppErrorType.auth:
        return context.l10n.errorSignInRequired;
      case AppErrorType.cacheEmpty:
      case AppErrorType.server:
      case AppErrorType.unknown:
        return context.l10n.errorServer;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.cart)),
      body: BlocConsumer<CartBloc, CartState>(
        listener: (BuildContext context, CartState state) {
          if (state.isEmpty && _lastItemCount > 0) {
            _showMessage(context.l10n.cartEmpty);
          }
          _lastItemCount = state.itemCount;
        },
        builder: (BuildContext context, CartState state) {
          if (state.isEmpty) {
            return _buildEmptyCart(context);
          }
          return _buildCartList(context, state);
        },
      ),
    );
  }

  Widget _buildEmptyCart(BuildContext context) {
    return EmptyState(
      title: context.l10n.cartEmpty,
      subtitle: context.l10n.cartEmptyHint,
      icon: Icons.shopping_cart_outlined,
      action: OutlinedButton(
        onPressed: () =>
            Navigator.of(context).pushReplacementNamed(RouteNames.home),
        child: Text(context.l10n.home),
      ),
    );
  }

  Widget _buildCartList(BuildContext context, CartState state) {
    return ListView(
      padding: const EdgeInsets.all(AppConstants.screenPadding),
      children: <Widget>[
        Text(
          context.l10n.cartItemCount(state.itemCount),
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 12),
        ...state.items.map(_buildItemTile),
        const SizedBox(height: 8),
        _buildSummaryCard(context, state),
        const SizedBox(height: 18),
        Text(
          context.l10n.choosePayment,
          style: Theme.of(context).textTheme.titleMedium
              ?.copyWith(fontWeight: FontWeight.w700),
        ),
        ..._paymentMethods.map(_buildPaymentTile),
        const SizedBox(height: 18),
        PrimaryButton(
          label: context.l10n.placeOrder,
          isLoading: _isPlacingOrder,
          onPressed: () => _placeOrder(state),
        ),
      ],
    );
  }

  Widget _buildItemTile(CartItem item) {
    return CartItemTile(
      item: item,
      onIncrement: () =>
          context.read<CartBloc>().add(IncrementMealQuantity(item.meal.id)),
      onDecrement: () =>
          context.read<CartBloc>().add(DecrementMealQuantity(item.meal.id)),
      onRemove: () =>
          context.read<CartBloc>().add(RemoveMealFromCart(item.meal.id)),
    );
  }

  Widget _buildSummaryCard(BuildContext context, CartState state) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: <Widget>[
            _summaryRow(
              context,
              context.l10n.cart,
              formatPrice(context.l10n, state.subtotal),
            ),
            const SizedBox(height: 6),
            _summaryRow(
              context,
              context.l10n.deliveryFee,
              formatPrice(context.l10n, state.deliveryFee),
            ),
            const Divider(height: 20),
            _summaryRow(
              context,
              context.l10n.total,
              formatPrice(context.l10n, state.total),
              emphasise: true,
            ),
          ],
        ),
      ),
    );
  }

  Widget _summaryRow(
    BuildContext context,
    String label,
    String value, {
    bool emphasise = false,
  }) {
    final ThemeData theme = Theme.of(context);
    final TextStyle? style = emphasise
        ? theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)
        : theme.textTheme.bodyMedium;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Text(label, style: style),
        Text(value, style: style?.copyWith(color: theme.colorScheme.primary)),
      ],
    );
  }

  Widget _buildPaymentTile(PaymentMethod method) {
    final bool isCash = method.id == 'cash';
    return RadioListTile<String>(
      value: method.id,
      groupValue: _paymentMethodId,
      onChanged: (String? value) {
        if (value != null) {
          setState(() => _paymentMethodId = value);
        }
      },
      title: Text(
        isCash ? context.l10n.cashOnDelivery : context.l10n.cardPayment,
      ),
      secondary: Icon(
        isCash ? Icons.payments_outlined : Icons.credit_card_rounded,
      ),
    );
  }
}
