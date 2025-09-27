import 'package:freezed_annotation/freezed_annotation.dart';

part 'add_email_response.freezed.dart';
part 'add_email_response.g.dart';

@freezed
class AddEmailResponse with _$AddEmailResponse {
  const factory AddEmailResponse({
    @JsonKey(name: 'user_id') required int userId,
    @JsonKey(name: 'email') required String email,
    @JsonKey(name: 'message') String? message,
  }) = _AddEmailResponse;

  factory AddEmailResponse.fromJson(Map<String, dynamic> json) =>
      _$AddEmailResponseFromJson(json);
}
