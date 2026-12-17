import '../../l10n/generated/app_localizations.dart';

/// Formats a price with the currency label for the current language.
String formatPrice(AppLocalizations l10n, double value) =>
    l10n.priceLabel(value.toStringAsFixed(0));
