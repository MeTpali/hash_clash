import 'package:freezed_annotation/freezed_annotation.dart';

import '../../core/widgets/types/encryption_type.dart';

part 'text_update_request.freezed.dart';
part 'text_update_request.g.dart';

@freezed
class TextUpdateRequest with _$TextUpdateRequest {
  const factory TextUpdateRequest({
    @JsonKey(name: 'id') required int id,
    @JsonKey(name: 'encryption_type') EncryptionType? encryptionType,
    @JsonKey(name: 'text') String? text,
    @JsonKey(name: 'is_active') bool? isActive,
  }) = _TextUpdateRequest;

  factory TextUpdateRequest.fromJson(Map<String, dynamic> json) =>
      _$TextUpdateRequestFromJson(json);
}
