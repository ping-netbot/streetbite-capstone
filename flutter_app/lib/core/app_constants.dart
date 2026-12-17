/// Application-wide constant values.
///
/// Kept in one place so no screen repeats a magic number or string.
class AppConstants {
  const AppConstants._();

  static const String appName = 'StreetBite';
  static const String appVersion = '1.0.0';

  /// Number of meals shown in the "Hot offers" carousel.
  static const int hotOfferCount = 5;

  /// Number of meals featured in the home PageView banner.
  static const int featuredCount = 3;

  static const double screenPadding = 20;
  static const double cardRadius = 18;
  static const double smallRadius = 12;
  static const double gridSpacing = 14;

  /// Flat delivery fee in Egyptian pounds.
  static const double deliveryFee = 15;

  /// Orders at or above this subtotal ship free.
  static const double freeDeliveryThreshold = 200;

  static const Duration shortAnimation = Duration(milliseconds: 350);
  static const Duration splashDuration = Duration(milliseconds: 2200);
  static const Duration apiTimeout = Duration(seconds: 20);
}
