import 'package:dio/dio.dart';

import '../api_endpoints.dart';
import '../app_constants.dart';

/// Singleton wrapper around [Dio].
///
/// Design pattern: Singleton - one HTTP client (one connection pool and one
/// interceptor stack) is shared by the whole application instead of every
/// repository creating its own.
class DioClient {
  DioClient._internal() {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiEndpoints.baseUrl,
        connectTimeout: AppConstants.apiTimeout,
        receiveTimeout: AppConstants.apiTimeout,
        responseType: ResponseType.json,
        headers: const {'Accept': 'application/json'},
      ),
    );
  }

  static final DioClient instance = DioClient._internal();

  late final Dio _dio;

  Dio get dio => _dio;

  /// Exposed so tests can swap in a mock adapter.
  set dio(Dio value) => _dio = value;
}
