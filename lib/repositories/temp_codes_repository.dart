import 'package:dio/dio.dart';

import '../core/utils/dio.dart';
import '../models/response_result/response_result.dart';
import '../models/temp_code_response/temp_code_response.dart';

class TempCodesRepository {
  final Dio _dio;
  const TempCodesRepository(this._dio);
  final path = '/temp-codes';

  Future<ResponseResult<TempCodeResponse>> sendEmailLoginCode({
    required int userId,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '$path/send-login-code',
        data: {'user_id': userId},
      );

      if (response.statusCode == 401) {
        return ResponseResult.error(
          ResponseError.unexpected(
            response.data!['message']?.toString() ??
                'Произошла непредвиденная ошибка',
          ),
        );
      }

      if (response.statusCode != null && response.statusCode == 200) {
        if (response.data == null) {
          return const ResponseResult.error(
            ResponseError.unexpected('Неудалось получить данные пользователя'),
          );
        }

        return ResponseResult.success(
          TempCodeResponse.fromJson(response.data!),
        );
      } else {
        return ResponseResult.error(
          ResponseError.server('Server error', response.statusCode),
        );
      }
    } on DioException catch (e) {
      return DioUtils.handleDioException<TempCodeResponse>(e);
    }
  }

  Future<ResponseResult<TempCodeResponse>> verifyEmailLoginCode({
    required int userId,
    required String code,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '$path/verify-login-code',
        data: {'user_id': userId, 'code': code},
      );

      if (response.statusCode == 401) {
        return ResponseResult.error(
          ResponseError.unexpected(
            response.data!['message']?.toString() ??
                'Произошла непредвиденная ошибка',
          ),
        );
      }

      if (response.statusCode != null && response.statusCode == 200) {
        if (response.data == null) {
          return const ResponseResult.error(
            ResponseError.unexpected('Неудалось получить данные пользователя'),
          );
        }

        return ResponseResult.success(
          TempCodeResponse.fromJson(response.data!),
        );
      } else {
        return ResponseResult.error(
          ResponseError.server('Server error', response.statusCode),
        );
      }
    } on DioException catch (e) {
      return DioUtils.handleDioException<TempCodeResponse>(e);
    }
  }
}
