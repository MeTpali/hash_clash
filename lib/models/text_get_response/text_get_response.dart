import 'package:freezed_annotation/freezed_annotation.dart';

import '../../core/widgets/types/encryption_type.dart';

part 'text_get_response.freezed.dart';
part 'text_get_response.g.dart';

@freezed
class TextGetResponse with _$TextGetResponse {
  const factory TextGetResponse({
    @JsonKey(name: 'id') required int id,
    @JsonKey(name: 'user_id') required int userId,
    @JsonKey(name: 'text') required String text,
    @JsonKey(name: 'encryption_type') required EncryptionType encryptionType,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'message') String? message,
  }) = _TextGetResponse;

  factory TextGetResponse.fromJson(Map<String, dynamic> json) =>
      _$TextGetResponseFromJson(json);
}
