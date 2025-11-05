import 'package:freezed_annotation/freezed_annotation.dart';

part 'totp_confirm_response.freezed.dart';
part 'totp_confirm_response.g.dart';

@freezed
class TotpConfirmResponse with _$TotpConfirmResponse {
  const factory TotpConfirmResponse({
    @JsonKey(name: 'user_id') required int userId,
    @JsonKey(name: 'message') required String message,
  }) = _TotpConfirmResponse;

  factory TotpConfirmResponse.fromJson(Map<String, dynamic> json) =>
      _$TotpConfirmResponseFromJson(json);
}
