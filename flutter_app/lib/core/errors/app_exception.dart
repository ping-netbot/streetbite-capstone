import 'app_error_type.dart';

/// Thrown by data sources and caught by repository implementations.
class AppException implements Exception {
  const AppException(this.type, {this.message});

  final AppErrorType type;
  final String? message;

  @override
  String toString() =>
      'AppException($type)${message == null ? '' : ': $message'}';
}
