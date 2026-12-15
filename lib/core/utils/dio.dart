import 'package:dio/dio.dart';

import '../../models/response_result/response_result.dart';

abstract class DioUtils {
  static ResponseResult<T> handleDioException<T>(DioException exception) {
    switch (exception.type) {
      case DioExceptionType.connectionTimeout:
        return ResponseResult<T>.error(
          const ResponseError.network('Connection timeout'),
        );
      case DioExceptionType.receiveTimeout:
        return ResponseResult<T>.error(
          const ResponseError.network('Receive timeout'),
        );
      case DioExceptionType.sendTimeout:
        return ResponseResult<T>.error(
          const ResponseError.network('Send timeout'),
        );
      case DioExceptionType.badResponse:
        final statusCode = exception.response?.statusCode;
        String message = 'Server error';
        if (exception.response?.data != null &&
            exception.response?.data is Map<String, dynamic>) {
          // ignore: avoid_dynamic_calls
          message = exception.response!.data['message'].toString();
        }
        return ResponseResult<T>.error(
          ResponseError.server(message, statusCode),
        );
      case DioExceptionType.cancel:
        return ResponseResult<T>.error(
          const ResponseError.unexpected('Request was cancelled'),
        );
      case DioExceptionType.badCertificate:
        return ResponseResult<T>.error(
          ResponseError.unexpected('Unexpected error: ${exception.message}'),
        );
      case DioExceptionType.connectionError:
        return ResponseResult<T>.error(
          ResponseError.unexpected('Unexpected error: ${exception.message}'),
        );
      case DioExceptionType.unknown:
        return ResponseResult<T>.error(
          ResponseError.unexpected('Unexpected error: ${exception.message}'),
        );
      default:
        return ResponseResult<T>.error(
          ResponseError.unexpected('Unexpected error: ${exception.message}'),
        );
    }
  }
}
