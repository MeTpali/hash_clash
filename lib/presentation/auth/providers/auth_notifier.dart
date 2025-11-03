import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../models/auth_request/auth_request.dart';
import '../../../models/register_request/register_request.dart';
import '../../../models/result/result.dart';
import '../../../models/totp_verify_request/totp_verify_request.dart';
import '../../../repositories/auth_repository.dart';
import '../../../repositories/temp_codes_repository.dart';
import 'auth_state.dart';

class AuthNotifier extends StateNotifier<AuthState> {
  final AuthRepository _authRepository;
  final TempCodesRepository _tempCodesRepository;
  AuthNotifier({
    required AuthRepository authRepository,
    required TempCodesRepository tempCodesRepository,
  }) : _authRepository = authRepository,
       _tempCodesRepository = tempCodesRepository,
       super(const AuthState.loggedOut());

  AuthState get authState => state;

  Future<Result<void>> signIn({
    required String login,
    required String password,
  }) async {
    final res = await _authRepository.login(
      authRequest: AuthRequest(login: login, password: password),
    );
    return res.when(
      success: (resp) async {
        // Если есть email, нужно верифицировать email
        if (resp.email != null && resp.email!.isNotEmpty) {
          state = AuthState.emailVerificationRequired(
            userId: resp.userId,
            email: resp.email!,
            totpEnabled: resp.totpEnabled,
          );
          return const Result.success(null);
        }
        // Если нет email но есть TOTP, верифицируем TOTP
        else if (resp.totpEnabled) {
          state = AuthState.totpVerificationRequired(userId: resp.userId);
          return const Result.success(null);
        }
        // Если нет ни email ни TOTP, сразу входим
        else {
          state = AuthState.sighnedIn(userId: resp.userId);
          return const Result.success(null);
        }
      },
      error: (error) => Result.error(error.message),
    );
  }

  Future<Result<void>> signUp({
    required String login,
    required String password,
  }) async {
    final res = await _authRepository.register(
      registerRequest: RegisterRequest(login: login, password: password),
    );
    return res.when(
      success: (resp) async {
        state = AuthState.sighnedIn(userId: resp.userId);
        return const Result.success(null);
      },
      error: (error) => Result.error(error.message),
    );
  }

  Future<void> sendEmailLoginCode({required int userId}) async =>
      _tempCodesRepository.sendEmailLoginCode(userId: userId);

  Future<Result<void>> verifyEmailLoginCode({
    required String code,
    required int userId,
  }) async {
    final result = await _tempCodesRepository.verifyEmailLoginCode(
      userId: userId,
      code: code,
    );

    return result.when(
      success: (response) async {
        if (response.success) {
          return const Result.success(null);
        }

        return Result.error(response.message);
      },
      error: (error) => Result.error(error.message),
    );
  }

  Future<Result<void>> verifyTotp({
    required String code,
    required int userId,
  }) async {
    final result = await _authRepository.verifyTotp(
      totpVerifyRequest: TotpVerifyRequest(userId: userId, code: code),
    );

    return result.when(
      success: (response) async {
        if (response.verified) {
          return const Result.success(null);
        }

        return const Result.error('Попробуйте ещё раз');
      },
      error: (error) => Result.error(error.message),
    );
  }

  Future<Result<void>> completeEmailVerification({
    required String code,
  }) async => state.maybeMap<Future<Result<void>>>(
    orElse: () async => const Result.error('Что-то пошло не так'),
    emailVerificationRequired: (acc) async {
      final result = await verifyEmailLoginCode(code: code, userId: acc.userId);
      return result.when(
        success: (_) async {
          // После успешной верификации email проверяем нужен ли TOTP
          if (acc.totpEnabled) {
            state = AuthState.totpVerificationRequired(userId: acc.userId);
          } else {
            state = AuthState.sighnedIn(userId: acc.userId);
          }
          return const Result.success(null);
        },
        error: (error) => Result.error(error),
      );
    },
  );

  Future<Result<void>> completeTotpVerification({required String code}) async =>
      state.maybeMap<Future<Result<void>>>(
        orElse: () async => const Result.error('Что-то пошло не так'),
        totpVerificationRequired: (acc) async {
          final result = await verifyTotp(code: code, userId: acc.userId);
          return result.when(
            success: (_) async {
              state = AuthState.sighnedIn(userId: acc.userId);
              return const Result.success(null);
            },
            error: (error) => Result.error(error),
          );
        },
      );

  Future<void> logout() async {
    state = const AuthState.loggedOut();
  }
}
