import 'package:dio/dio.dart';

import '../core/utils/dio.dart';
import '../models/response_result/response_result.dart';
import '../models/user_response/user_response.dart';

class UserRepository {
  final Dio _dio;
  const UserRepository(this._dio);
  final path = '/users';

  Future<ResponseResult<UserResponse>> fetchMe({required int userId}) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>('$path/$userId');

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

        return ResponseResult.success(UserResponse.fromJson(response.data!));
      } else {
        return ResponseResult.error(
          ResponseError.server('Server error', response.statusCode),
        );
      }
    } on DioException catch (e) {
      return DioUtils.handleDioException<UserResponse>(e);
    }
  }
}
