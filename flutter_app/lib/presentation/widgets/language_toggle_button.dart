import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/utils/l10n_extension.dart';
import '../blocs/locale/locale_cubit.dart';
import '../blocs/locale/locale_state.dart';

/// Switches the app between English and Arabic at runtime.
class LanguageToggleButton extends StatelessWidget {
  const LanguageToggleButton({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LocaleCubit, LocaleState>(
      builder: (BuildContext context, LocaleState state) {
        return TextButton(
          onPressed: () => context.read<LocaleCubit>().toggle(),
          child: Text(
            state.isArabic ? context.l10n.english : context.l10n.arabic,
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
        );
      },
    );
  }
}
