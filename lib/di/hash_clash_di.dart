import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../presentation/auth/providers/auth_notifier.dart';
import '../presentation/auth/providers/auth_state.dart';
import '../presentation/profile/providers/profile_notifier.dart';
import '../presentation/profile/providers/profile_state.dart';
import '../repositories/auth_repository.dart';
import '../repositories/temp_codes_repository.dart';
import '../repositories/user_repository.dart';
import 'di.dart';

abstract class HashClashDi {
  static final authProvider = StateNotifierProvider<AuthNotifier, AuthState>(
    (ref) => AuthNotifier(
      authRepository: getIt<AuthRepository>(),
      tempCodesRepository: getIt<TempCodesRepository>(),
    ),
  );

  static final profileProvider =
      StateNotifierProvider<ProfileNotifier, ProfileState>((ref) {
        final notifier = ProfileNotifier(
          authNotifier: ref.watch(authProvider.notifier),
          authRepository: getIt<AuthRepository>(),
          userRepository: getIt<UserRepository>(),
        );
        unawaited(notifier.init());
        return notifier;
      });
}
