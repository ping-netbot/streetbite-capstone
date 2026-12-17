import 'payment_method.dart';

/// Cash is collected on delivery, so there is nothing to settle up front.
class CashPayment implements PaymentMethod {
  const CashPayment();

  @override
  String get id => 'cash';

  @override
  Future<bool> process(double amount) async => true;
}
