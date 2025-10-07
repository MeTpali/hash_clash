import 'package:dio/dio.dart';

import '../core/utils/dio.dart';
import '../core/widgets/types/encryption_type.dart';
import '../models/response_result/response_result.dart';
import '../models/text_create_request/text_create_request.dart';
import '../models/text_create_response/text_create_response.dart';
import '../models/text_delete_response/text_delete_response.dart';
import '../models/text_get_response/text_get_response.dart';
import '../models/text_list_response/text_list_response.dart';
import '../models/text_update_request/text_update_request.dart';
import '../models/text_update_response/text_update_response.dart';

class TextsRepository {
  final Dio _dio;
  const TextsRepository(this._dio);
  final path = '/texts';

  Future<ResponseResult<TextCreateResponse>> createText({
    required TextCreateRequest textCreateRequest,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '$path/',
        data: textCreateRequest.toJson(),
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
            ResponseError.unexpected('Произошла непредвиденная ошибка'),
          );
        }

        return ResponseResult.success(
          TextCreateResponse.fromJson(response.data!),
        );
      } else {
        return ResponseResult.error(
          ResponseError.server('Server error', response.statusCode),
        );
      }
    } on DioException catch (e) {
      return DioUtils.handleDioException<TextCreateResponse>(e);
    }
  }

  Future<ResponseResult<TextListResponse>> fetchUserTexts({
    required int userId,
    bool? isActive,
    EncryptionType? encryptionType,
  }) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '$path/register',
        queryParameters: {
          'user_id': userId,
          'is_active': ?isActive,
          'encryption_type': ?encryptionType?.name,
        },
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
            ResponseError.unexpected('Неудалось получить тексты'),
          );
        }

        return ResponseResult.success(
          TextListResponse.fromJson(response.data!),
        );
      } else {
        return const ResponseResult.error(
          ResponseError.unexpected('Произошла непредвиденная ошибка'),
        );
      }
    } on DioException catch (e) {
      return DioUtils.handleDioException<TextListResponse>(e);
    }
  }

  Future<ResponseResult<TextGetResponse>> fetchText({
    required int textId,
    required int userId,
  }) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '$path/$textId',
        queryParameters: {'text_id': textId, 'user_id': userId},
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
            ResponseError.unexpected('Неудалось получить текст'),
          );
        }

        return ResponseResult.success(TextGetResponse.fromJson(response.data!));
      } else {
        return ResponseResult.error(
          ResponseError.server('Server error', response.statusCode),
        );
      }
    } on DioException catch (e) {
      return DioUtils.handleDioException<TextGetResponse>(e);
    }
  }

  Future<ResponseResult<TextUpdateResponse>> updateText({
    required int textId,
    required int userId,
    required TextUpdateRequest textUpdateRequest,
  }) async {
    try {
      final response = await _dio.put<Map<String, dynamic>>(
        '$path/$textId',
        queryParameters: {'text_id': textId, 'user_id': userId},
        data: textUpdateRequest.toJson(),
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
            ResponseError.unexpected('Неудалось обновить текст'),
          );
        }

        return ResponseResult.success(
          TextUpdateResponse.fromJson(response.data!),
        );
      } else {
        return ResponseResult.error(
          ResponseError.server('Server error', response.statusCode),
        );
      }
    } on DioException catch (e) {
      return DioUtils.handleDioException<TextUpdateResponse>(e);
    }
  }

  Future<ResponseResult<TextDeleteResponse>> deleteText({
    required int textId,
    required int userId,
  }) async {
    try {
      final response = await _dio.delete<Map<String, dynamic>>(
        '$path/$textId',
        queryParameters: {'text_id': textId, 'user_id': userId},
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
            ResponseError.unexpected('Неудалось подтвердить код'),
          );
        }

        return ResponseResult.success(
          TextDeleteResponse.fromJson(response.data!),
        );
      } else {
        return ResponseResult.error(
          ResponseError.server('Server error', response.statusCode),
        );
      }
    } on DioException catch (e) {
      return DioUtils.handleDioException<TextDeleteResponse>(e);
    }
  }

  Future<ResponseResult<TextListResponse>> adminTexts() async {
    try {
      final response = await _dio.get<Map<String, dynamic>>('$path/admin/all');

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
            ResponseError.unexpected('Неудалось обновить почту'),
          );
        }

        return ResponseResult.success(
          TextListResponse.fromJson(response.data!),
        );
      } else {
        return ResponseResult.error(
          ResponseError.server('Server error', response.statusCode),
        );
      }
    } on DioException catch (e) {
      return DioUtils.handleDioException<TextListResponse>(e);
    }
  }
}
