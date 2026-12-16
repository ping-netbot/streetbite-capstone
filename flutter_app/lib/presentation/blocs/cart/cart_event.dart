import 'package:equatable/equatable.dart';

import '../../../domain/entities/meal.dart';

/// Events accepted by [CartBloc].
abstract class CartEvent extends Equatable {
  const CartEvent();

  @override
  List<Object?> get props => <Object?>[];
}

/// Adds one portion of a meal (or bumps the existing line).
class AddMealToCart extends CartEvent {
  const AddMealToCart(this.meal);

  final Meal meal;

  @override
  List<Object?> get props => <Object?>[meal.id];
}

/// Removes a line completely.
class RemoveMealFromCart extends CartEvent {
  const RemoveMealFromCart(this.mealId);

  final String mealId;

  @override
  List<Object?> get props => <Object?>[mealId];
}

/// +1 on an existing line.
class IncrementMealQuantity extends CartEvent {
  const IncrementMealQuantity(this.mealId);

  final String mealId;

  @override
  List<Object?> get props => <Object?>[mealId];
}

/// -1 on an existing line, removing it when it reaches zero.
class DecrementMealQuantity extends CartEvent {
  const DecrementMealQuantity(this.mealId);

  final String mealId;

  @override
  List<Object?> get props => <Object?>[mealId];
}

/// Empties the cart after an order is placed.
class ClearCart extends CartEvent {
  const ClearCart();
}
