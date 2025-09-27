import 'package:freezed_annotation/freezed_annotation.dart';

import '../../core/widgets/types/user_type.dart';

part 'user_response.freezed.dart';
part 'user_response.g.dart';

@freezed
class UserResponse with _$UserResponse {
  const factory UserResponse({
    @JsonKey(name: 'id') required int id,
    @JsonKey(name: 'username') required String username,
    @JsonKey(name: 'user_type') required UserType userType,
    @JsonKey(name: 'is_email_confirmed') required bool isEmailConfirmed,
    @JsonKey(name: 'is_totp_confirmed') required bool isTotpConfirmed,
    @JsonKey(name: 'is_active') required bool isActive,
    @JsonKey(name: 'email') String? email,
    @JsonKey(name: 'created_at') DateTime? createdAt,
  }) = _UserResponse;

  factory UserResponse.fromJson(Map<String, dynamic> json) =>
      _$UserResponseFromJson(json);
}
