import 'package:freezed_annotation/freezed_annotation.dart';

import '../../core/widgets/types/encryption_type.dart';

part 'text_create_request.freezed.dart';
part 'text_create_request.g.dart';

@freezed
class TextCreateRequest with _$TextCreateRequest {
  const factory TextCreateRequest({
    @JsonKey(name: 'user_id') required int userId,
    @JsonKey(name: 'encryption_type') required EncryptionType encryptionType,
    @JsonKey(name: 'text') required String text,
  }) = _TextCreateRequest;

  factory TextCreateRequest.fromJson(Map<String, dynamic> json) =>
      _$TextCreateRequestFromJson(json);
}
