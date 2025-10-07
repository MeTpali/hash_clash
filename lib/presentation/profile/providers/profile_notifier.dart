import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../repositories/user_repository.dart';
import '../../auth/providers/auth_notifier.dart';
import '../../auth/providers/auth_state.dart';
import 'profile_state.dart';

class ProfileNotifier extends StateNotifier<ProfileState> {
  final AuthNotifier _authNotifier;
  final UserRepository _userRepository;
  ProfileNotifier({
    required AuthNotifier authNotifier,
    required UserRepository userRepository,
  }) : _authNotifier = authNotifier,
       _userRepository = userRepository,
       super(const ProfileState.idle());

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

  Future<void> tryFetchUser() async => _authNotifier.authState.mapOrNull(
    sighnedIn: (auth) async => fetchUser(auth.userId),
  );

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

  @override
  void dispose() {
    unawaited(_sub?.cancel());
    _sub = null;
    super.dispose();
  }
}
