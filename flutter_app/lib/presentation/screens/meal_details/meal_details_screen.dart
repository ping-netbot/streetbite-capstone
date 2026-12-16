import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/app_constants.dart';
import '../../../core/constants/menu_prices.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../core/utils/price_formatter.dart';
import '../../../domain/entities/meal.dart';
import '../../blocs/auth/auth_cubit.dart';
import '../../blocs/cart/cart_bloc.dart';
import '../../blocs/cart/cart_event.dart';
import '../../blocs/cart/cart_state.dart';
import '../../blocs/favourites/favourites_cubit.dart';
import '../../blocs/favourites/favourites_state.dart';

/// Full meal information with the add-to-cart action.
///
/// The meal arrives through the route arguments, so the screen needs no
/// network call of its own.
class MealDetailsScreen extends StatefulWidget {
  const MealDetailsScreen({required this.meal, super.key});

  final Meal meal;

  @override
  State<MealDetailsScreen> createState() => _MealDetailsScreenState();
}

class _MealDetailsScreenState extends State<MealDetailsScreen> {
  int _lastCount = 0;

  @override
  void initState() {
    super.initState();
    _lastCount = context.read<CartBloc>().state.itemCount;
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final Meal meal = widget.meal;
    final double price = MenuPrices.forCategory(meal.category);
    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.mealDetails),
        actions: <Widget>[
          BlocBuilder<FavouritesCubit, FavouritesState>(
            builder: (BuildContext context, FavouritesState state) {
              final bool isFavourite = state.contains(meal.id);
              return IconButton(
                tooltip: isFavourite
                    ? context.l10n.removeFromFavourites
                    : context.l10n.addToFavourites,
                onPressed: () => _toggleFavourite(context),
                icon: Icon(
                  isFavourite
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                  color: isFavourite ? theme.colorScheme.error : null,
                ),
              );
            },
          ),
        ],
      ),
      body: ListView(
        children: <Widget>[
          AspectRatio(
            aspectRatio: 16 / 11,
            child: Image.network(
              meal.thumbnailUrl,
              fit: BoxFit.cover,
              errorBuilder: _imageFallback,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppConstants.screenPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  meal.name,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: <Widget>[
                    Chip(
                      avatar: const Icon(Icons.category_outlined, size: 16),
                      label: Text(meal.category),
                    ),
                    Chip(
                      avatar: const Icon(Icons.public_rounded, size: 16),
                      label: Text(meal.area),
                    ),
                    Chip(
                      avatar: const Icon(Icons.payments_outlined, size: 16),
                      label: Text(formatPrice(context.l10n, price)),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  context.l10n.instructions,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Text(
                      meal.instructions,
                      style: theme.textTheme.bodyMedium?.copyWith(height: 1.6),
                    ),
                  ),
                ),
                const SizedBox(height: 90),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildCartBar(context, meal, price),
    );
  }

  Widget _buildCartBar(BuildContext context, Meal meal, double price) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.screenPadding),
        child: BlocConsumer<CartBloc, CartState>(
          listener: (BuildContext context, CartState state) {
            _onCartChanged(context, state, meal);
          },
          builder: (BuildContext context, CartState state) {
            return FilledButton.icon(
              onPressed: () =>
                  context.read<CartBloc>().add(AddMealToCart(meal)),
              icon: const Icon(Icons.add_shopping_cart_rounded),
              label: Text(
                '${context.l10n.addToCart} · ${context.l10n.cartItemCount(state.itemCount)}',
              ),
            );
          },
        ),
      ),
    );
  }

  void _onCartChanged(BuildContext context, CartState state, Meal meal) {
    if (state.itemCount > _lastCount) {
      final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
      messenger.hideCurrentSnackBar();
      messenger.showSnackBar(
        SnackBar(content: Text(context.l10n.addedToCart(meal.name))),
      );
    }
    _lastCount = state.itemCount;
  }

  void _toggleFavourite(BuildContext context) {
    final String uid = context.read<AuthCubit>().state.user?.uid ?? '';
    context.read<FavouritesCubit>().toggle(uid, widget.meal);
  }

  Widget _imageFallback(
    BuildContext context,
    Object error,
    StackTrace? stackTrace,
  ) {
    return ColoredBox(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: const Icon(Icons.restaurant_rounded, size: 48),
    );
  }
}
