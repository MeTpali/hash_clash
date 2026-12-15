import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/widgets/types/encryption_type.dart';
import '../../../../core/widgets/types/user_type.dart';
import '../../../../repositories/texts_repository.dart';
import '../../../profile/providers/profile_notifier.dart';
import '../../../profile/providers/profile_state.dart';
import 'texts_state.dart';

class TextsNotifier extends StateNotifier<TextsState> {
  final ProfileNotifier _profileNotifier;
  final TextsRepository _textsRepository;
  TextsNotifier({
    required ProfileNotifier profileNotifier,
    required TextsRepository textsRepository,
  }) : _profileNotifier = profileNotifier,
       _textsRepository = textsRepository,
       super(const TextsState());

  StreamSubscription<ProfileState>? _sub;

  Future<void> init() async {
    _sub ??= _profileNotifier.stream.listen(_onProfile);
    await _onProfile(_profileNotifier.profileState);
  }

  Future<void> _onProfile(ProfileState authState) async {
    if (!mounted) return;
    await authState.mapOrNull(
      user: (user) async {
        if (user.type == UserType.admin) {
          await fetchAdminTexts();
          return;
        }
        await _fetchTexts(userId: user.id);
      },
    );
  }

  Future<void> tryFetchTexts() async {
    await _profileNotifier.profileState.mapOrNull(
      user: (user) async {
        if (user.type == UserType.admin) {
          await fetchAdminTexts();
          return;
        }
        await _fetchTexts(userId: user.id);
      },
    );
  }

  Future<void> fetchTexts({
    required int userId,
    EncryptionType? encryptionType,
    bool? isActive,
  }) async {
    await _profileNotifier.profileState.mapOrNull(
      user: (user) async {
        if (user.type == UserType.admin) {
          await fetchAdminTexts();
          return;
        }
        await _fetchTexts(
          userId: user.id,
          encryptionType: encryptionType,
          isActive: isActive,
        );
      },
      idle: (_) async {
        await _fetchTexts(
          userId: userId,
          encryptionType: encryptionType,
          isActive: isActive,
        );
      },
    );
  }

  Future<void> _fetchTexts({
    required int userId,
    EncryptionType? encryptionType,
    bool? isActive,
  }) async {
    final result = await _textsRepository.fetchUserTexts(
      userId: userId,
      encryptionType: encryptionType,
      isActive: isActive,
    );

    result.when(
      success: (textResult) => state = TextsState(texts: textResult.texts),
      error: (error) => state = const TextsState(),
    );
  }

  Future<void> fetchAdminTexts() async {
    final result = await _textsRepository.adminTexts();

    result.when(
      success: (textResult) => state = TextsState(texts: textResult.texts),
      error: (error) => state = const TextsState(),
    );
  }

  @override
  void dispose() {
    unawaited(_sub?.cancel());
    _sub = null;
    super.dispose();
  }
}
