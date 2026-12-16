import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:streetbite/domain/entities/meal.dart';
import 'package:streetbite/presentation/blocs/cart/cart_bloc.dart';
import 'package:streetbite/presentation/blocs/cart/cart_event.dart';
import 'package:streetbite/presentation/blocs/cart/cart_state.dart';

const Meal _meal = Meal(
  id: '1',
  name: 'Koshary',
  category: 'Vegetarian',
  area: 'Egyptian',
  thumbnailUrl: '',
  instructions: '',
);

void main() {
  group('CartBloc', () {
    test('starts empty', () {
      expect(CartBloc().state.isEmpty, isTrue);
    });

    blocTest<CartBloc, CartState>(
      'adds a meal and counts one item',
      build: CartBloc.new,
      act: (CartBloc bloc) => bloc.add(const AddMealToCart(_meal)),
      expect: () => <Matcher>[
        isA<CartState>()
            .having((CartState state) => state.itemCount, 'itemCount', 1)
            .having((CartState state) => state.subtotal, 'subtotal', 70),
      ],
    );

    blocTest<CartBloc, CartState>(
      'adding the same meal twice keeps one line with quantity two',
      build: CartBloc.new,
      act: (CartBloc bloc) => bloc
        ..add(const AddMealToCart(_meal))
        ..add(const AddMealToCart(_meal)),
      verify: (CartBloc bloc) {
        expect(bloc.state.items.length, 1);
        expect(bloc.state.items.first.quantity, 2);
        expect(bloc.state.itemCount, 2);
      },
    );

    blocTest<CartBloc, CartState>(
      'removing the last line empties the cart',
      build: CartBloc.new,
      act: (CartBloc bloc) => bloc
        ..add(const AddMealToCart(_meal))
        ..add(const RemoveMealFromCart('1')),
      verify: (CartBloc bloc) {
        expect(bloc.state.isEmpty, isTrue);
        expect(bloc.state.total, 0);
      },
    );

    blocTest<CartBloc, CartState>(
      'decrementing from one removes the line',
      build: CartBloc.new,
      act: (CartBloc bloc) => bloc
        ..add(const AddMealToCart(_meal))
        ..add(const DecrementMealQuantity('1')),
      verify: (CartBloc bloc) => expect(bloc.state.isEmpty, isTrue),
    );

    blocTest<CartBloc, CartState>(
      'delivery is free above the threshold',
      build: CartBloc.new,
      act: (CartBloc bloc) {
        for (int i = 0; i < 3; i++) {
          bloc.add(const AddMealToCart(_meal));
        }
      },
      verify: (CartBloc bloc) {
        expect(bloc.state.subtotal, greaterThanOrEqualTo(200));
        expect(bloc.state.deliveryFee, 0);
      },
    );
  });
}
