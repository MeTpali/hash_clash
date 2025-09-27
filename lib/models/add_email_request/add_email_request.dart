import 'package:freezed_annotation/freezed_annotation.dart';

part 'add_email_request.freezed.dart';
part 'add_email_request.g.dart';

@freezed
class AddEmailRequest with _$AddEmailRequest {
  const factory AddEmailRequest({
    @JsonKey(name: 'user_id') required int userId,
    @JsonKey(name: 'email') required String email,
  }) = _AddEmailRequest;

  factory AddEmailRequest.fromJson(Map<String, dynamic> json) =>
      _$AddEmailRequestFromJson(json);
}
