import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'core/app_constants.dart';
import 'core/routing/app_router.dart';
import 'core/routing/route_names.dart';
import 'core/services/preferences_service.dart';
import 'core/theme/app_theme.dart';
import 'domain/usecases/sign_in_usecase.dart';
import 'domain/usecases/sign_out_usecase.dart';
import 'domain/usecases/sign_up_usecase.dart';
import 'domain/usecases/toggle_favourite_usecase.dart';
import 'domain/usecases/watch_auth_state_usecase.dart';
import 'domain/usecases/watch_favourites_usecase.dart';
import 'injection.dart';
import 'l10n/generated/app_localizations.dart';
import 'presentation/blocs/auth/auth_cubit.dart';
import 'presentation/blocs/cart/cart_bloc.dart';
import 'presentation/blocs/favourites/favourites_cubit.dart';
import 'presentation/blocs/locale/locale_cubit.dart';
import 'presentation/blocs/locale/locale_state.dart';
import 'presentation/blocs/theme/theme_bloc.dart';
import 'presentation/blocs/theme/theme_state.dart';

/// Root widget: provides the long-lived blocs and reacts to the theme and
/// language selections.
class StreetBiteApp extends StatelessWidget {
  const StreetBiteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: <BlocProvider<dynamic>>[
        BlocProvider<ThemeBloc>(
          create: (_) => ThemeBloc(getIt<PreferencesService>()),
        ),
        BlocProvider<LocaleCubit>(
          create: (_) => LocaleCubit(getIt<PreferencesService>()),
        ),
        BlocProvider<AuthCubit>(
          create: (_) => AuthCubit(
            signIn: getIt<SignInUseCase>(),
            signUp: getIt<SignUpUseCase>(),
            signOut: getIt<SignOutUseCase>(),
            watchAuthState: getIt<WatchAuthStateUseCase>(),
          ),
        ),
        BlocProvider<CartBloc>(create: (_) => CartBloc()),
        BlocProvider<FavouritesCubit>(
          create: (_) => FavouritesCubit(
            watchFavourites: getIt<WatchFavouritesUseCase>(),
            toggleFavourite: getIt<ToggleFavouriteUseCase>(),
          ),
        ),
      ],
      child: BlocBuilder<ThemeBloc, ThemeState>(
        builder: (BuildContext context, ThemeState themeState) {
          return BlocBuilder<LocaleCubit, LocaleState>(
            builder: (BuildContext context, LocaleState localeState) {
              return MaterialApp(
                title: AppConstants.appName,
                debugShowCheckedModeBanner: false,
                theme: AppTheme.light(),
                darkTheme: AppTheme.dark(),
                themeMode: themeState.isDark ? ThemeMode.dark : ThemeMode.light,
                locale: localeState.locale,
                supportedLocales: AppLocalizations.supportedLocales,
                localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
                  AppLocalizations.delegate,
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],
                initialRoute: RouteNames.splash,
                onGenerateRoute: AppRouter.onGenerateRoute,
              );
            },
          );
        },
      ),
    );
  }
}
