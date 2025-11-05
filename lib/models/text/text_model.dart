import 'package:freezed_annotation/freezed_annotation.dart';

import '../../core/widgets/types/encryption_type.dart';

part 'text_model.freezed.dart';
part 'text_model.g.dart';

@freezed
class TextModel with _$TextModel {
  const factory TextModel({
    @JsonKey(name: 'id') required int id,
    @JsonKey(name: 'user_id') required int userId,
    @JsonKey(name: 'encryption_type') required EncryptionType encryptionType,
    @JsonKey(name: 'text') required String text,
    @JsonKey(name: 'is_active') @Default(true) bool isActive,
    @JsonKey(name: 'created_at') DateTime? createdAt,
  }) = _TextModel;

  factory TextModel.fromJson(Map<String, dynamic> json) =>
      _$TextModelFromJson(json);
}
