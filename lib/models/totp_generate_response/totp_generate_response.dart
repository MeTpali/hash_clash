import 'package:freezed_annotation/freezed_annotation.dart';

part 'totp_generate_response.freezed.dart';
part 'totp_generate_response.g.dart';

@freezed
class TotpGenerateResponse with _$TotpGenerateResponse {
  const factory TotpGenerateResponse({
    @JsonKey(name: 'user_id') required int userId,
    @JsonKey(name: 'totp_uri') required String totpUri,
    @JsonKey(name: 'message') String? message,
  }) = _TotpGenerateResponse;

  factory TotpGenerateResponse.fromJson(Map<String, dynamic> json) =>
      _$TotpGenerateResponseFromJson(json);
}
