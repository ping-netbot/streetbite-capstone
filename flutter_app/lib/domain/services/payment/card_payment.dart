import 'payment_method.dart';

/// Card payments are authorised before the order is written to Firestore.
///
/// The authorisation call is injected so the real gateway can be plugged in
/// later without touching the order flow.
class CardPayment implements PaymentMethod {
  const CardPayment({this.authorize});

  final Future<bool> Function(double amount)? authorize;

  @override
  String get id => 'card';

  @override
  Future<bool> process(double amount) async {
    final Future<bool> Function(double amount)? handler = authorize;
    if (handler == null) {
      return false;
    }
    return handler(amount);
  }
}
