import 'package:freezed_annotation/freezed_annotation.dart';

part 'totp_confirm_request.freezed.dart';
part 'totp_confirm_request.g.dart';

@freezed
class TotpConfirmRequest with _$TotpConfirmRequest {
  const factory TotpConfirmRequest({
    @JsonKey(name: 'user_id') required int userId,
    @JsonKey(name: 'code') required String code,
  }) = _TotpConfirmRequest;

  factory TotpConfirmRequest.fromJson(Map<String, dynamic> json) =>
      _$TotpConfirmRequestFromJson(json);
}
