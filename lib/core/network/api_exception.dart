import 'package:dio/dio.dart';

sealed class ApiException implements Exception {
  const ApiException(this.message, {this.statusCode});

  final String message;
  final int? statusCode;

  factory ApiException.fromDioException(DioException exception) {
    final statusCode = exception.response?.statusCode;

    return switch (exception.type) {
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout => NetworkApiException(
        'The request timed out.',
        statusCode: statusCode,
      ),

      DioExceptionType.badResponse => ServerApiException(
        _extractServerMessage(exception),
        statusCode: statusCode,
      ),

      DioExceptionType.cancel => const NetworkApiException(
        'The request was cancelled.',
      ),

      DioExceptionType.connectionError => const NetworkApiException(
        'No internet connection.',
      ),

      DioExceptionType.badCertificate => const NetworkApiException(
        'Invalid server certificate.',
      ),

      DioExceptionType.unknown => NetworkApiException(
        exception.message ?? 'Unknown network error.',
        statusCode: statusCode,
      ),
    };
  }

  static String _extractServerMessage(DioException exception) {
    final data = exception.response?.data;

    if (data is Map<String, dynamic>) {
      final detail = data['detail'];
      final title = data['title'];

      if (detail is String && detail.isNotEmpty) {
        return detail;
      }

      if (title is String && title.isNotEmpty) {
        return title;
      }
    }

    return 'Server error.';
  }

  @override
  String toString() {
    return 'ApiException(statusCode: $statusCode, message: $message)';
  }
}

final class NetworkApiException extends ApiException {
  const NetworkApiException(super.message, {super.statusCode});
}

final class ServerApiException extends ApiException {
  const ServerApiException(super.message, {super.statusCode});
}
