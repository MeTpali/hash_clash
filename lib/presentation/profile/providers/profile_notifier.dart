import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../models/add_email_request/add_email_request.dart';
import '../../../models/totp_confirm_request/totp_confirm_request.dart';
import '../../../models/totp_generate_request/totp_generate_request.dart';
import '../../../models/update_email_request/update_email_request.dart';
import '../../../repositories/auth_repository.dart';
import '../../../repositories/user_repository.dart';
import '../../auth/providers/auth_notifier.dart';
import '../../auth/providers/auth_state.dart';
import 'profile_state.dart';

class ProfileNotifier extends StateNotifier<ProfileState> {
  final AuthNotifier _authNotifier;
  final AuthRepository _authRepository;
  final UserRepository _userRepository;
  ProfileNotifier({
    required AuthNotifier authNotifier,
    required AuthRepository authRepository,
    required UserRepository userRepository,
  }) : _authNotifier = authNotifier,
       _authRepository = authRepository,
       _userRepository = userRepository,
       super(const ProfileState.idle());

  ProfileState get profileState => state;

  StreamSubscription<AuthState>? _sub;

  Future<void> init() async {
    _sub ??= _authNotifier.stream.listen(_onAuth);
    await _onAuth(_authNotifier.authState);
  }

  Future<void> _onAuth(AuthState authState) async {
    if (!mounted) return;
    await authState.mapOrNull(
      sighnedIn: (auth) async => fetchUser(auth.userId),
    );
  }

  Future<void> tryFetchUser() async {
    await _authNotifier.authState.mapOrNull(
      sighnedIn: (auth) async => fetchUser(auth.userId),
    );
  }

  Future<void> fetchUser(int id) async {
    final result = await _userRepository.fetchMe(userId: id);

    result.when(
      success: (user) => state = ProfileState.user(
        id: user.id,
        username: user.username,
        type: user.userType,
        isEmailConfirmed: user.isEmailConfirmed,
        isTotpConfirmed: user.isTotpConfirmed,
        email: user.email,
        createdAt: user.createdAt,
      ),
      error: (error) {},
    );
  }

  Future<String?> generateTotp() async => state.mapOrNull<Future<String?>>(
    user: (user) async {
      final result = await _authRepository.generateTotp(
        totpGenerateRequest: TotpGenerateRequest(userId: user.id),
      );

      return result.whenOrNull(success: (response) => response.totpUri);
    },
  );

  Future<void> confirmTotp({required String code}) async =>
      state.mapOrNull<Future<void>>(
        user: (user) async {
          final result = await _authRepository.confirmTotp(
            totpConfirmRequest: TotpConfirmRequest(userId: user.id, code: code),
          );

          await result.whenOrNull(
            success: (response) async => fetchUser(response.userId),
          );
        },
      );

  Future<void> addEmail({required String email}) async =>
      state.mapOrNull<Future<void>>(
        user: (user) async {
          final result = await _authRepository.addEmail(
            addEmailRequest: AddEmailRequest(userId: user.id, email: email),
          );

          await result.whenOrNull(
            success: (response) async => fetchUser(response.userId),
          );
        },
      );

  Future<void> sendEmailConfirmation() async => state.mapOrNull<Future<void>>(
    user: (user) async {
      final result = await _authRepository.sendEmailConfirmation(
        userId: user.id,
      );

      await result.whenOrNull(
        success: (response) async => fetchUser(response.userId),
      );
    },
  );

  Future<void> updateEmail({required String email}) async =>
      state.mapOrNull<Future<void>>(
        user: (user) async {
          final result = await _authRepository.updateEmail(
            updateEmailRequest: UpdateEmailRequest(
              userId: user.id,
              email: email,
            ),
          );

          await result.whenOrNull(
            success: (response) async => fetchUser(response.userId),
          );
        },
      );

  Future<void> confirmEmail({required String code}) async =>
      state.mapOrNull<Future<void>>(
        user: (user) async =>
            _authRepository.sendEmailConfirmation(userId: user.id),
      );

  @override
  void dispose() {
    unawaited(_sub?.cancel());
    _sub = null;
    super.dispose();
  }
}
