import '../../domain/entities/vendor.dart';

/// Five hard-coded street-food vendors across Egyptian cities.
///
/// The map is a bonus feature, so the vendor list is local data rather than a
/// network call.
class VendorLocalDataSource {
  const VendorLocalDataSource();

  List<Vendor> fetchVendors() => const <Vendor>[
    Vendor(
      id: 'v1',
      name: 'Cairo Koshary Corner',
      cuisine: 'Egyptian',
      rating: 4.8,
      city: 'Cairo',
      latitude: 30.0444,
      longitude: 31.2357,
    ),
    Vendor(
      id: 'v2',
      name: 'Alexandria Sea Grill',
      cuisine: 'Seafood',
      rating: 4.6,
      city: 'Alexandria',
      latitude: 31.2001,
      longitude: 29.9187,
    ),
    Vendor(
      id: 'v3',
      name: 'Giza Shawarma House',
      cuisine: 'Grills',
      rating: 4.5,
      city: 'Giza',
      latitude: 30.0131,
      longitude: 31.2089,
    ),
    Vendor(
      id: 'v4',
      name: 'Mansoura Feteer Cart',
      cuisine: 'Pastry',
      rating: 4.7,
      city: 'Mansoura',
      latitude: 31.0409,
      longitude: 31.3785,
    ),
    Vendor(
      id: 'v5',
      name: 'Tanta Taameya Stand',
      cuisine: 'Breakfast',
      rating: 4.4,
      city: 'Tanta',
      latitude: 30.7865,
      longitude: 31.0004,
    ),
  ];
}
