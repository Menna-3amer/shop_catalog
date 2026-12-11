import 'package:dio/dio.dart';

class AppException implements Exception {
  const AppException(this.message);

  final String message;

  @override
  String toString() => message;
}

class DioErrorHandler {
  DioErrorHandler._();

  static AppException handle(DioException error) {
    return AppException(messageFor(error));
  }

  static String messageFor(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionError:
        return 'No internet connection. Please check your network and try again.';
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return 'The connection timed out. Please try again.';
      case DioExceptionType.badResponse:
        final code = error.response?.statusCode;
        return 'Server error (${code ?? 'unknown'}). Please try again later.';
      case DioExceptionType.badCertificate:
        return 'A secure connection could not be established.';
      case DioExceptionType.cancel:
        return 'The request was cancelled.';
      case DioExceptionType.unknown:
        return 'Something went wrong. Please try again.';
    }
  }
}
