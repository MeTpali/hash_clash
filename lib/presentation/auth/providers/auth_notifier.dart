import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../models/auth_request/auth_request.dart';
import '../../../models/register_request/register_request.dart';
import '../../../models/result/result.dart';
import '../../../repositories/auth_repository.dart';
import 'auth_state.dart';

class AuthNotifier extends StateNotifier<AuthState> {
  final AuthRepository _authRepository;
  AuthNotifier({required AuthRepository authRepository})
    : _authRepository = authRepository,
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
        state = AuthState.sighnedIn(userId: resp.userId);
        return const Result.success(null);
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

  Future<void> logout() async {
    state = const AuthState.loggedOut();
  }
}
