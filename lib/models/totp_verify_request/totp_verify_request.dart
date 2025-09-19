import 'package:freezed_annotation/freezed_annotation.dart';

part 'totp_verify_request.freezed.dart';
part 'totp_verify_request.g.dart';

@freezed
class TotpVerifyRequest with _$TotpVerifyRequest {
  const factory TotpVerifyRequest({
    @JsonKey(name: 'user_id') required int userId,
    @JsonKey(name: 'code') required String code,
  }) = _TotpVerifyRequest;

  factory TotpVerifyRequest.fromJson(Map<String, dynamic> json) =>
      _$TotpVerifyRequestFromJson(json);
}
