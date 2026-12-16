import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/app_constants.dart';
import '../../../core/constants/menu_prices.dart';
import '../../../core/errors/app_error_type.dart';
import '../../../core/routing/route_names.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../domain/entities/meal.dart';
import '../../../domain/usecases/get_cached_meals_usecase.dart';
import '../../../domain/usecases/get_meals_usecase.dart';
import '../../../injection.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../blocs/auth/auth_cubit.dart';
import '../../blocs/auth/auth_state.dart';
import '../../blocs/cart/cart_bloc.dart';
import '../../blocs/cart/cart_event.dart';
import '../../blocs/cart/cart_state.dart';
import '../../blocs/favourites/favourites_cubit.dart';
import '../../blocs/favourites/favourites_state.dart';
import '../../blocs/meals/meals_bloc.dart';
import '../../blocs/meals/meals_event.dart';
import '../../blocs/meals/meals_state.dart';
import '../../widgets/cart_badge_button.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/error_view.dart';
import '../../widgets/featured_banner.dart';
import '../../widgets/hot_offers_list.dart';
import '../../widgets/language_toggle_button.dart';
import '../../widgets/loading_view.dart';
import '../../widgets/meal_card.dart';
import '../../widgets/section_header.dart';
import '../../widgets/theme_toggle_button.dart';

/// Home: search, featured banner, hot offers and the meal grid.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final AuthState auth = context.read<AuthCubit>().state;
    final String? uid = auth.user?.uid;
    if (uid != null && uid.isNotEmpty && !auth.isGuest) {
      context.read<FavouritesCubit>().start(uid);
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _addToCart(Meal meal) {
    context.read<CartBloc>().add(AddMealToCart(meal));
    final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(content: Text(context.l10n.addedToCart(meal.name))),
    );
  }

  void _openDetails(Meal meal) {
    Navigator.of(context).pushNamed(RouteNames.mealDetails, arguments: meal);
  }

  String _errorMessage(AppLocalizations l10n, AppErrorType? type) {
    switch (type) {
      case AppErrorType.network:
        return l10n.errorNetwork;
      case AppErrorType.timeout:
        return l10n.errorTimeout;
      case AppErrorType.cacheEmpty:
        return l10n.errorCacheEmpty;
      case AppErrorType.server:
        return l10n.errorServer;
      case AppErrorType.auth:
      case AppErrorType.firebaseNotConfigured:
      case AppErrorType.unknown:
      case null:
        return l10n.errorUnknown;
    }
  }

  int _columns(BuildContext context) {
    final double width = MediaQuery.sizeOf(context).width;
    if (width >= 1000) {
      return 4;
    }
    if (width >= 700) {
      return 3;
    }
    return 2;
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<MealsBloc>(
      create: (_) => MealsBloc(
        getMeals: getIt<GetMealsUseCase>(),
        getCachedMeals: getIt<GetCachedMealsUseCase>(),
      )..add(const MealsRequested()),
      child: Scaffold(
        appBar: AppBar(
          title: Text(context.l10n.appName),
          actions: <Widget>[
            const LanguageToggleButton(),
            const ThemeToggleButton(),
            IconButton(
              tooltip: context.l10n.mapTooltip,
              onPressed: () =>
                  Navigator.of(context).pushNamed(RouteNames.vendorMap),
              icon: const Icon(Icons.map_outlined),
            ),
            CartBadgeButton(
              onPressed: () => Navigator.of(context).pushNamed(RouteNames.cart),
            ),
            IconButton(
              tooltip: context.l10n.profileTooltip,
              onPressed: () =>
                  Navigator.of(context).pushNamed(RouteNames.profile),
              icon: const Icon(Icons.person_outline_rounded),
            ),
          ],
        ),
        body: BlocBuilder<MealsBloc, MealsState>(
          builder: (BuildContext context, MealsState state) {
            if (state.status == MealsStatus.loading && state.meals.isEmpty) {
              return const LoadingView();
            }
            if (state.status == MealsStatus.failure) {
              return ErrorView(
                message: _errorMessage(context.l10n, state.errorType),
                onRetry: () => context.read<MealsBloc>().add(
                  const MealsRefreshRequested(),
                ),
              );
            }
            return _buildBody(context, state);
          },
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context, MealsState state) {
    final List<Meal> visible = state.visibleMeals;
    return RefreshIndicator(
      onRefresh: () async {
        context.read<MealsBloc>().add(const MealsRefreshRequested());
      },
      child: CustomScrollView(
        slivers: <Widget>[
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                AppConstants.screenPadding,
                8,
                AppConstants.screenPadding,
                12,
              ),
              child: TextField(
                controller: _searchController,
                onChanged: (String value) =>
                    context.read<MealsBloc>().add(MealsSearchChanged(value)),
                decoration: InputDecoration(
                  hintText: context.l10n.searchHint,
                  prefixIcon: const Icon(Icons.search_rounded),
                  suffixIcon: state.isSearching
                      ? IconButton(
                          tooltip: context.l10n.clearSearch,
                          onPressed: () {
                            _searchController.clear();
                            context.read<MealsBloc>().add(
                              const MealsSearchChanged(''),
                            );
                          },
                          icon: const Icon(Icons.close_rounded),
                        )
                      : null,
                ),
              ),
            ),
          ),
          if (state.isFromCache)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppConstants.screenPadding,
                  0,
                  AppConstants.screenPadding,
                  8,
                ),
                child: Row(
                  children: <Widget>[
                    Icon(
                      Icons.cloud_off_rounded,
                      size: 16,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        context.l10n.cachedMenuNotice,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          if (!state.isSearching) ...<Widget>[
            SliverToBoxAdapter(
              child: FeaturedBanner(
                meals: state.featured,
                priceOf: (Meal meal) => MenuPrices.forCategory(meal.category),
                onMealTap: _openDetails,
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppConstants.screenPadding,
                  18,
                  AppConstants.screenPadding,
                  10,
                ),
                child: SectionHeader(title: context.l10n.hotOffers),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsetsDirectional.only(
                  start: AppConstants.screenPadding,
                ),
                child: HotOffersList(
                  meals: state.hotOffers,
                  priceOf: (Meal meal) => MenuPrices.forCategory(meal.category),
                  onMealTap: _openDetails,
                  onAddToCart: _addToCart,
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppConstants.screenPadding,
                  18,
                  AppConstants.screenPadding,
                  10,
                ),
                child: SectionHeader(title: context.l10n.popularMeals),
              ),
            ),
          ] else
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppConstants.screenPadding,
                  0,
                  AppConstants.screenPadding,
                  10,
                ),
                child: SectionHeader(
                  title: context.l10n.searchResultsFor(state.query),
                ),
              ),
            ),
          if (visible.isEmpty)
            SliverFillRemaining(
              hasScrollBody: false,
              child: EmptyState(
                title: state.isSearching
                    ? context.l10n.noSearchResults
                    : context.l10n.emptyMeals,
                subtitle: context.l10n.cartEmptyHint,
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.screenPadding,
              ),
              sliver: SliverGrid(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: _columns(context),
                  mainAxisSpacing: AppConstants.gridSpacing,
                  crossAxisSpacing: AppConstants.gridSpacing,
                  childAspectRatio: 0.72,
                ),
                delegate: SliverChildBuilderDelegate(
                  (BuildContext context, int index) =>
                      _mealCard(context, visible[index]),
                  childCount: visible.length,
                ),
              ),
            ),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }

  Widget _mealCard(BuildContext context, Meal meal) {
    return BlocBuilder<FavouritesCubit, FavouritesState>(
      builder: (BuildContext context, FavouritesState favState) {
        return MealCard(
          meal: meal,
          price: MenuPrices.forCategory(meal.category),
          onTap: () => _openDetails(meal),
          onAddToCart: () => _addToCart(meal),
          isFavourite: favState.contains(meal.id),
          onToggleFavourite: () => _toggleFavourite(context, meal),
        );
      },
    );
  }

  void _toggleFavourite(BuildContext context, Meal meal) {
    final String uid = context.read<AuthCubit>().state.user?.uid ?? '';
    context.read<FavouritesCubit>().toggle(uid, meal);
  }
}
