/// TheMealDB endpoints used by the remote data source.
class ApiEndpoints {
  const ApiEndpoints._();

  static const String baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  /// Returns the full meal list (25 meals with category, area and instructions).
  static const String meals = '$baseUrl/search.php';

  /// Lookup endpoint, kept for meal refreshes by id.
  static const String mealById = '$baseUrl/lookup.php';
}
