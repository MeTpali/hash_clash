import 'package:freezed_annotation/freezed_annotation.dart';

part 'totp_verify_response.freezed.dart';
part 'totp_verify_response.g.dart';

@freezed
class TotpVerifyResponse with _$TotpVerifyResponse {
  const factory TotpVerifyResponse({
    @JsonKey(name: 'user_id') required int userId,
    @JsonKey(name: 'verified') required bool verified,
    @JsonKey(name: 'message') String? message,
  }) = _TotpVerifyResponse;

  factory TotpVerifyResponse.fromJson(Map<String, dynamic> json) =>
      _$TotpVerifyResponseFromJson(json);
}
