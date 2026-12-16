import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/app_constants.dart';
import '../../../core/routing/route_names.dart';
import '../../../core/services/preferences_service.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../injection.dart';
import '../../blocs/auth/auth_cubit.dart';
import '../../blocs/auth/auth_state.dart';

/// Splash screen with the fade-in logo, then the correct first route.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  )..forward();

  late final Animation<double> _fade = CurvedAnimation(
    parent: _controller,
    curve: Curves.easeIn,
  );

  @override
  void initState() {
    super.initState();
    unawaited(_decideNextRoute());
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _decideNextRoute() async {
    final AuthState authState = await _awaitAuthState();
    await Future<void>.delayed(AppConstants.splashDuration);
    if (!mounted) {
      return;
    }
    final PreferencesService preferences = getIt<PreferencesService>();
    if (!preferences.hasSeenOnboarding) {
      await Navigator.of(context).pushReplacementNamed(RouteNames.onboarding);
      return;
    }
    await Navigator.of(context).pushReplacementNamed(
      authState.isAuthenticated ? RouteNames.home : RouteNames.login,
    );
  }

  /// Waits for the first real authentication event instead of guessing.
  Future<AuthState> _awaitAuthState() async {
    final AuthCubit cubit = context.read<AuthCubit>();
    if (cubit.state.status != AuthStatus.unknown) {
      return cubit.state;
    }
    final Completer<AuthState> completer = Completer<AuthState>();
    final StreamSubscription<AuthState> subscription = cubit.stream.listen((
      AuthState state,
    ) {
      if (state.status != AuthStatus.unknown && !completer.isCompleted) {
        completer.complete(state);
      }
    });
    final AuthState result = await completer.future.timeout(
      const Duration(seconds: 3),
      onTimeout: () => cubit.state,
    );
    await subscription.cancel();
    return result;
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Scaffold(
      body: Center(
        child: FadeTransition(
          opacity: _fade,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Container(
                height: 108,
                width: 108,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: <BoxShadow>[
                    BoxShadow(
                      color: theme.colorScheme.primary.withValues(alpha: 0.35),
                      blurRadius: 24,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.lunch_dining_rounded,
                  size: 58,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 22),
              Text(
                context.l10n.appName,
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                context.l10n.appTagline,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
