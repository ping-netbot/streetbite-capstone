import 'package:dio/dio.dart';

import '../../core/api_endpoints.dart';
import '../../core/errors/app_error_type.dart';
import '../../core/errors/app_exception.dart';
import '../../core/network/dio_client.dart';
import '../models/meal_list_model.dart';
import '../models/meal_model.dart';
import 'meal_data_source.dart';

/// Reads the live menu from TheMealDB through Dio.
class MealRemoteDataSource implements MealDataSource {
  const MealRemoteDataSource(this._client);

  final DioClient _client;

  @override
  Future<List<MealModel>> fetchMeals() async {
    try {
      final Response<dynamic> response = await _client.dio.get<dynamic>(
        ApiEndpoints.meals,
        queryParameters: <String, dynamic>{'s': ''},
      );
      final Object? data = response.data;
      if (data is! Map<Object?, Object?>) {
        throw const AppException(AppErrorType.server);
      }
      return MealListModel.fromApiJson(Map<String, dynamic>.from(data)).meals;
    } on DioException catch (error) {
      throw AppException(_mapDioError(error));
    }
  }

  AppErrorType _mapDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return AppErrorType.timeout;
      case DioExceptionType.connectionError:
        return AppErrorType.network;
      case DioExceptionType.badResponse:
      case DioExceptionType.badCertificate:
      case DioExceptionType.cancel:
      case DioExceptionType.unknown:
        return AppErrorType.server;
    }
  }
}
