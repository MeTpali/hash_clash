import 'package:freezed_annotation/freezed_annotation.dart';

part 'send_email_confirmation_response.freezed.dart';
part 'send_email_confirmation_response.g.dart';

@freezed
class SendEmailConfirmationResponse with _$SendEmailConfirmationResponse {
  const factory SendEmailConfirmationResponse({
    @JsonKey(name: 'user_id') required int userId,
    @JsonKey(name: 'message') String? message,
  }) = _SendEmailConfirmationResponse;

  factory SendEmailConfirmationResponse.fromJson(Map<String, dynamic> json) =>
      _$SendEmailConfirmationResponseFromJson(json);
}
