import 'package:freezed_annotation/freezed_annotation.dart';

part 'totp_generate_request.freezed.dart';
part 'totp_generate_request.g.dart';

@freezed
class TotpGenerateRequest with _$TotpGenerateRequest {
  const factory TotpGenerateRequest({
    @JsonKey(name: 'user_id') required int userId,
  }) = _TotpGenerateRequest;

  factory TotpGenerateRequest.fromJson(Map<String, dynamic> json) =>
      _$TotpGenerateRequestFromJson(json);
}
