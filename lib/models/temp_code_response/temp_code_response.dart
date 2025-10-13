import 'package:freezed_annotation/freezed_annotation.dart';

part 'temp_code_response.freezed.dart';
part 'temp_code_response.g.dart';

@freezed
class TempCodeResponse with _$TempCodeResponse {
  const factory TempCodeResponse({
    @JsonKey(name: 'success') required bool success,
    @JsonKey(name: 'message') required String message,
    @JsonKey(name: 'expires_at') String? expiresAt,
  }) = _TempCodeResponse;

  factory TempCodeResponse.fromJson(Map<String, dynamic> json) =>
      _$TempCodeResponseFromJson(json);
}
