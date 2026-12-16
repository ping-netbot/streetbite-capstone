import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/menu_prices.dart';
import '../../../domain/entities/cart_item.dart';
import 'cart_event.dart';
import 'cart_state.dart';

/// Owns the cart. Every screen that adds or removes a meal dispatches here, so
/// the badge, the totals and the order all read the same state.
class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(const CartState()) {
    on<AddMealToCart>(_onAdd);
    on<RemoveMealFromCart>(_onRemove);
    on<IncrementMealQuantity>(_onIncrement);
    on<DecrementMealQuantity>(_onDecrement);
    on<ClearCart>(_onClear);
  }

  void _onAdd(AddMealToCart event, Emitter<CartState> emit) {
    final List<CartItem> items = List<CartItem>.of(state.items);
    final int index = items.indexWhere(
      (CartItem item) => item.meal.id == event.meal.id,
    );
    if (index >= 0) {
      final CartItem existing = items[index];
      items[index] = existing.copyWith(quantity: existing.quantity + 1);
    } else {
      items.add(
        CartItem(
          meal: event.meal,
          unitPrice: MenuPrices.forCategory(event.meal.category),
        ),
      );
    }
    emit(state.copyWith(items: items));
  }

  void _onRemove(RemoveMealFromCart event, Emitter<CartState> emit) {
    emit(
      state.copyWith(
        items: state.items
            .where((CartItem item) => item.meal.id != event.mealId)
            .toList(growable: false),
      ),
    );
  }

  void _onIncrement(IncrementMealQuantity event, Emitter<CartState> emit) {
    emit(
      state.copyWith(
        items: state.items
            .map((CartItem item) {
              if (item.meal.id != event.mealId) {
                return item;
              }
              return item.copyWith(quantity: item.quantity + 1);
            })
            .toList(growable: false),
      ),
    );
  }

  void _onDecrement(DecrementMealQuantity event, Emitter<CartState> emit) {
    final List<CartItem> items = <CartItem>[];
    for (final CartItem item in state.items) {
      if (item.meal.id != event.mealId) {
        items.add(item);
        continue;
      }
      if (item.quantity > 1) {
        items.add(item.copyWith(quantity: item.quantity - 1));
      }
    }
    emit(state.copyWith(items: items));
  }

  void _onClear(ClearCart event, Emitter<CartState> emit) {
    emit(const CartState());
  }
}
