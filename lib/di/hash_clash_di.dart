import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../presentation/auth/providers/auth_notifier.dart';
import '../presentation/auth/providers/auth_state.dart';
import '../repositories/auth_repository.dart';
import 'di.dart';

abstract class HashClashDi {
  static final authProvider = StateNotifierProvider<AuthNotifier, AuthState>(
    (ref) => AuthNotifier(authRepository: getIt<AuthRepository>()),
  );
}
