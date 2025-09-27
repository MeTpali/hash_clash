import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_email_response.freezed.dart';
part 'update_email_response.g.dart';

@freezed
class UpdateEmailResponse with _$UpdateEmailResponse {
  const factory UpdateEmailResponse({
    @JsonKey(name: 'user_id') required int userId,
    @JsonKey(name: 'email') required String email,
    @JsonKey(name: 'message') String? message,
  }) = _UpdateEmailResponse;

  factory UpdateEmailResponse.fromJson(Map<String, dynamic> json) =>
      _$UpdateEmailResponseFromJson(json);
}
