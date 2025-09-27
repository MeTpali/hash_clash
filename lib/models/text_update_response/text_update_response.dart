import 'package:freezed_annotation/freezed_annotation.dart';

import '../../core/widgets/types/encryption_type.dart';

part 'text_update_response.freezed.dart';
part 'text_update_response.g.dart';

@freezed
class TextUpdateResponse with _$TextUpdateResponse {
  const factory TextUpdateResponse({
    @JsonKey(name: 'id') required int id,
    @JsonKey(name: 'user_id') required int userId,
    @JsonKey(name: 'text') required String text,
    @JsonKey(name: 'encryption_type') required EncryptionType encryptionType,
    @JsonKey(name: 'is_active') required bool isActive,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'message') String? message,
  }) = _TextUpdateResponse;

  factory TextUpdateResponse.fromJson(Map<String, dynamic> json) =>
      _$TextUpdateResponseFromJson(json);
}
