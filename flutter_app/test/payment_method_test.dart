import 'package:flutter_test/flutter_test.dart';
import 'package:streetbite/domain/services/payment/card_payment.dart';
import 'package:streetbite/domain/services/payment/cash_payment.dart';
import 'package:streetbite/domain/services/payment/payment_method.dart';

void main() {
  group('payment methods', () {
    test('cash is always approved and needs no gateway', () async {
      const PaymentMethod cash = CashPayment();
      expect(cash.id, 'cash');
      expect(await cash.process(250), isTrue);
    });

    test(
      'card without an authoriser is declined instead of silently accepted',
      () async {
        const PaymentMethod card = CardPayment();
        expect(card.id, 'card');
        expect(await card.process(250), isFalse);
      },
    );

    test('card approves through the injected authoriser', () async {
      final PaymentMethod card = CardPayment(
        authorize: (double amount) async => amount <= 500,
      );
      expect(await card.process(250), isTrue);
      expect(await card.process(900), isFalse);
    });
  });
}
