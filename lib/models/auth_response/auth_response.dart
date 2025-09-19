import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_response.freezed.dart';
part 'auth_response.g.dart';

@freezed
class AuthResponse with _$AuthResponse {
  const factory AuthResponse({
    @JsonKey(name: 'user_id') required int userId,
    @JsonKey(name: 'message') String? message,
    @JsonKey(name: 'email') String? email,
    @JsonKey(name: 'totp_enabled') @Default(false) bool totpEnabled,
  }) = _AuthResponse;

  factory AuthResponse.fromJson(Map<String, dynamic> json) =>
      _$AuthResponseFromJson(json);
}
