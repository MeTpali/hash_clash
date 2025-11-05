// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'text_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TextModelImpl _$$TextModelImplFromJson(Map<String, dynamic> json) =>
    _$TextModelImpl(
      id: (json['id'] as num).toInt(),
      userId: (json['user_id'] as num).toInt(),
      encryptionType: $enumDecode(
        _$EncryptionTypeEnumMap,
        json['encryption_type'],
      ),
      text: json['text'] as String,
      isActive: json['is_active'] as bool? ?? true,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$$TextModelImplToJson(_$TextModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'encryption_type': _$EncryptionTypeEnumMap[instance.encryptionType]!,
      'text': instance.text,
      'is_active': instance.isActive,
      'created_at': instance.createdAt?.toIso8601String(),
    };

const _$EncryptionTypeEnumMap = {
  EncryptionType.rsa: 'rsa',
  EncryptionType.grasshopper: 'grasshopper',
};
