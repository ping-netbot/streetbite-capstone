import 'package:flutter/material.dart';

import '../../core/app_constants.dart';
import '../../core/utils/l10n_extension.dart';
import '../../core/utils/price_formatter.dart';
import '../../domain/entities/meal.dart';

/// Horizontal list of the five "Hot offers" meals.
class HotOffersList extends StatelessWidget {
  const HotOffersList({
    required this.meals,
    required this.priceOf,
    required this.onMealTap,
    required this.onAddToCart,
    super.key,
  });

  final List<Meal> meals;
  final double Function(Meal meal) priceOf;
  final void Function(Meal meal) onMealTap;
  final void Function(Meal meal) onAddToCart;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return SizedBox(
      height: 132,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: meals.length,
        separatorBuilder: (BuildContext context, int index) =>
            const SizedBox(width: 12),
        itemBuilder: (BuildContext context, int index) {
          final Meal meal = meals[index];
          return SizedBox(
            width: 230,
            child: Card(
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () => onMealTap(meal),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    children: <Widget>[
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          meal.thumbnailUrl,
                          height: 74,
                          width: 74,
                          fit: BoxFit.cover,
                          errorBuilder:
                              (
                                BuildContext context,
                                Object error,
                                StackTrace? stackTrace,
                              ) => Container(
                                height: 74,
                                width: 74,
                                color:
                                    theme.colorScheme.surfaceContainerHighest,
                                child: const Icon(Icons.restaurant_rounded),
                              ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: <Widget>[
                            Text(
                              meal.name,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              formatPrice(context.l10n, priceOf(meal)),
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: theme.colorScheme.primary,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Align(
                              alignment: AlignmentDirectional.centerStart,
                              child: TextButton.icon(
                                onPressed: () => onAddToCart(meal),
                                style: TextButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                  minimumSize: const Size(0, 28),
                                  tapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                ),
                                icon: const Icon(Icons.add_rounded, size: 16),
                                label: Text(context.l10n.addToCart),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
