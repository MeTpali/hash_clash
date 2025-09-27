import 'package:freezed_annotation/freezed_annotation.dart';

import '../../core/widgets/types/encryption_type.dart';

part 'text_create_response.freezed.dart';
part 'text_create_response.g.dart';

@freezed
class TextCreateResponse with _$TextCreateResponse {
  const factory TextCreateResponse({
    @JsonKey(name: 'id') required int id,
    @JsonKey(name: 'user_id') required int userId,
    @JsonKey(name: 'encryption_type') required EncryptionType encryptionType,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'message') String? message,
  }) = _TextCreateResponse;

  factory TextCreateResponse.fromJson(Map<String, dynamic> json) =>
      _$TextCreateResponseFromJson(json);
}
