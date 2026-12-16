import 'dart:async';

import 'package:flutter/material.dart';

import '../../../core/app_constants.dart';
import '../../../core/routing/route_names.dart';
import '../../../core/services/preferences_service.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../injection.dart';
import '../../widgets/language_toggle_button.dart';
import '../../widgets/theme_toggle_button.dart';

/// Three-page introduction with a fade-in per page.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _page = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    await getIt<PreferencesService>().setOnboardingSeen();
    if (!mounted) {
      return;
    }
    await Navigator.of(context).pushReplacementNamed(RouteNames.login);
  }

  void _next() {
    if (_page == 2) {
      unawaited(_finish());
      return;
    }
    _controller.nextPage(
      duration: AppConstants.shortAnimation,
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<_OnboardingPage> pages = <_OnboardingPage>[
      _OnboardingPage(
        icon: Icons.storefront_rounded,
        title: context.l10n.onboardingTitle1,
        body: context.l10n.onboardingBody1,
      ),
      _OnboardingPage(
        icon: Icons.shopping_bag_rounded,
        title: context.l10n.onboardingTitle2,
        body: context.l10n.onboardingBody2,
      ),
      _OnboardingPage(
        icon: Icons.translate_rounded,
        title: context.l10n.onboardingTitle3,
        body: context.l10n.onboardingBody3,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        actions: const <Widget>[LanguageToggleButton(), ThemeToggleButton()],
      ),
      body: SafeArea(
        child: Column(
          children: <Widget>[
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: pages.length,
                onPageChanged: (int index) => setState(() => _page = index),
                itemBuilder: (BuildContext context, int index) =>
                    _OnboardingPageView(page: pages[index]),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List<Widget>.generate(pages.length, (int index) {
                final bool active = index == _page;
                return AnimatedContainer(
                  duration: AppConstants.shortAnimation,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  height: 8,
                  width: active ? 22 : 8,
                  decoration: BoxDecoration(
                    color: active
                        ? Theme.of(context).colorScheme.primary
                        : Theme.of(context).colorScheme.outlineVariant,
                    borderRadius: BorderRadius.circular(8),
                  ),
                );
              }),
            ),
            Padding(
              padding: const EdgeInsets.all(AppConstants.screenPadding),
              child: Row(
                children: <Widget>[
                  TextButton(
                    onPressed: _page == 2 ? null : () => unawaited(_finish()),
                    child: Text(context.l10n.skip),
                  ),
                  const Spacer(),
                  FilledButton(
                    onPressed: _next,
                    style: FilledButton.styleFrom(
                      minimumSize: const Size(140, 50),
                    ),
                    child: Text(
                      _page == 2 ? context.l10n.getStarted : context.l10n.next,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OnboardingPage {
  const _OnboardingPage({
    required this.icon,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final String title;
  final String body;
}

class _OnboardingPageView extends StatelessWidget {
  const _OnboardingPageView({required this.page});

  final _OnboardingPage page;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: const Duration(milliseconds: 600),
      builder: (BuildContext context, double value, Widget? child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 24 * (1 - value)),
            child: child,
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppConstants.screenPadding,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Container(
              height: 180,
              width: 180,
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: Icon(
                page.icon,
                size: 84,
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(height: 36),
            Text(
              page.title,
              textAlign: TextAlign.center,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 14),
            Text(
              page.body,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
