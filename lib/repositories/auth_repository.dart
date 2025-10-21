import 'package:dio/dio.dart';

import '../core/utils/dio.dart';
import '../models/add_email_request/add_email_request.dart';
import '../models/add_email_response/add_email_response.dart';
import '../models/auth_request/auth_request.dart';
import '../models/auth_response/auth_response.dart';
import '../models/register_request/register_request.dart';
import '../models/register_response/register_response.dart';
import '../models/response_result/response_result.dart';
import '../models/send_email_confirmation_response/send_email_confirmation_response.dart';
import '../models/totp_confirm_request/totp_confirm_request.dart';
import '../models/totp_confirm_response/totp_confirm_response.dart';
import '../models/totp_generate_request/totp_generate_request.dart';
import '../models/totp_generate_response/totp_generate_response.dart';
import '../models/totp_verify_request/totp_verify_request.dart';
import '../models/totp_verify_response/totp_verify_response.dart';
import '../models/update_email_request/update_email_request.dart';
import '../models/update_email_response/update_email_response.dart';

class AuthRepository {
  final Dio _dio;
  const AuthRepository(this._dio);
  final path = '/auth';

  Future<ResponseResult<AuthResponse>> login({
    required AuthRequest authRequest,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '$path/login',
        data: authRequest.toJson(),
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

        return ResponseResult.success(AuthResponse.fromJson(response.data!));
      } else {
        return ResponseResult.error(
          ResponseError.server('Server error', response.statusCode),
        );
      }
    } on DioException catch (e) {
      return DioUtils.handleDioException<AuthResponse>(e);
    }
  }

  Future<ResponseResult<RegisterResponse>> register({
    required RegisterRequest registerRequest,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '$path/register',
        data: registerRequest.toJson(),
      );

      if (response.statusCode == 401) {
        return ResponseResult.error(
          ResponseError.unexpected(
            response.data!['message']?.toString() ??
                'Произошла непредвиденная ошибка',
          ),
        );
      }

      if (response.statusCode != null && response.statusCode == 201) {
        if (response.data == null) {
          return const ResponseResult.error(
            ResponseError.unexpected('Произошла непредвиденная ошибка'),
          );
        }

        return ResponseResult.success(
          RegisterResponse.fromJson(response.data!),
        );
      } else {
        return const ResponseResult.error(
          ResponseError.unexpected('Произошла непредвиденная ошибка'),
        );
      }
    } on DioException catch (e) {
      return DioUtils.handleDioException<RegisterResponse>(e);
    }
  }

  Future<ResponseResult<TotpGenerateResponse>> generateTotp({
    required TotpGenerateRequest totpGenerateRequest,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '$path/totp/generate',
        data: totpGenerateRequest.toJson(),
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
            ResponseError.unexpected('Неудалось сгенерировать код'),
          );
        }

        return ResponseResult.success(
          TotpGenerateResponse.fromJson(response.data!),
        );
      } else {
        return ResponseResult.error(
          ResponseError.server('Server error', response.statusCode),
        );
      }
    } on DioException catch (e) {
      return DioUtils.handleDioException<TotpGenerateResponse>(e);
    }
  }

  Future<ResponseResult<TotpVerifyResponse>> verifyTotp({
    required TotpVerifyRequest totpVerifyRequest,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '$path/totp/verify',
        data: totpVerifyRequest.toJson(),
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
          TotpVerifyResponse.fromJson(response.data!),
        );
      } else {
        return ResponseResult.error(
          ResponseError.server('Server error', response.statusCode),
        );
      }
    } on DioException catch (e) {
      return DioUtils.handleDioException<TotpVerifyResponse>(e);
    }
  }

  Future<ResponseResult<TotpConfirmResponse>> confirmTotp({
    required TotpConfirmRequest totpConfirmRequest,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '$path/totp/confirm',
        data: totpConfirmRequest.toJson(),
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
          TotpConfirmResponse.fromJson(response.data!),
        );
      } else {
        return ResponseResult.error(
          ResponseError.server('Server error', response.statusCode),
        );
      }
    } on DioException catch (e) {
      return DioUtils.handleDioException<TotpConfirmResponse>(e);
    }
  }

  Future<ResponseResult<AddEmailResponse>> addEmail({
    required AddEmailRequest addEmailRequest,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '$path/email/add',
        data: addEmailRequest.toJson(),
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
            ResponseError.unexpected('Неудалось добавить почту'),
          );
        }

        return ResponseResult.success(
          AddEmailResponse.fromJson(response.data!),
        );
      } else {
        return ResponseResult.error(
          ResponseError.server('Server error', response.statusCode),
        );
      }
    } on DioException catch (e) {
      return DioUtils.handleDioException<AddEmailResponse>(e);
    }
  }

  Future<ResponseResult<UpdateEmailResponse>> updateEmail({
    required UpdateEmailRequest updateEmailRequest,
  }) async {
    try {
      final response = await _dio.put<Map<String, dynamic>>(
        '$path/email/update',
        data: updateEmailRequest.toJson(),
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
            ResponseError.unexpected('Неудалось обновить почту'),
          );
        }

        return ResponseResult.success(
          UpdateEmailResponse.fromJson(response.data!),
        );
      } else {
        return ResponseResult.error(
          ResponseError.server('Server error', response.statusCode),
        );
      }
    } on DioException catch (e) {
      return DioUtils.handleDioException<UpdateEmailResponse>(e);
    }
  }

  Future<ResponseResult<SendEmailConfirmationResponse>> sendEmailConfirmation({
    required int userId,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '$path/send-email-confirmation',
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
          SendEmailConfirmationResponse.fromJson(response.data!),
        );
      } else {
        return ResponseResult.error(
          ResponseError.server('Server error', response.statusCode),
        );
      }
    } on DioException catch (e) {
      return DioUtils.handleDioException<SendEmailConfirmationResponse>(e);
    }
  }
}
