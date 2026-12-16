/// SOLID: the cart and the order use case depend on this abstraction, never
/// on a concrete payment type. Adding a new way to pay means adding a class,
/// not editing the checkout code (open for extension, closed for modification).
abstract interface class PaymentMethod {
  /// Stable id stored with the order in Firestore.
  String get id;

  /// Whether this method needs to settle money before the order is placed.
  Future<bool> process(double amount);
}
