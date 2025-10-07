import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/widgets/types/user_type.dart';

part 'profile_state.freezed.dart';

@freezed
class ProfileState with _$ProfileState {
  const factory ProfileState.idle() = IdleProfileState;

  const factory ProfileState.user({
    required int id,
    required String username,
    required UserType type,
    required bool isEmailConfirmed,
    required bool isTotpConfirmed,
    String? email,
    DateTime? createdAt,
  }) = UserProfileState;
}
