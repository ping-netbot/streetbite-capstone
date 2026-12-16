/// Menu prices in Egyptian pounds.
///
/// TheMealDB returns no price field, so StreetBite prices each meal from its
/// category. The mapping is explicit (and documented in the README) so the
/// cart, the order and the receipts all agree on the same number.
class MenuPrices {
  const MenuPrices._();

  static const double _fallback = 60;

  static const Map<String, double> _byCategory = <String, double>{
    'Beef': 120,
    'Chicken': 95,
    'Seafood': 140,
    'Dessert': 45,
    'Vegetarian': 70,
    'Side': 35,
    'Breakfast': 50,
    'Miscellaneous': 65,
    'Pasta': 85,
    'Pork': 130,
    'Lamb': 150,
    'Goat': 145,
  };

  static double forCategory(String category) =>
      _byCategory[category] ?? _fallback;
}
