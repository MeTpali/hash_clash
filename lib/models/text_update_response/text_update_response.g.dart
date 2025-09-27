// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'text_update_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TextUpdateResponseImpl _$$TextUpdateResponseImplFromJson(
  Map<String, dynamic> json,
) => _$TextUpdateResponseImpl(
  id: (json['id'] as num).toInt(),
  userId: (json['user_id'] as num).toInt(),
  text: json['text'] as String,
  encryptionType: $enumDecode(_$EncryptionTypeEnumMap, json['encryption_type']),
  isActive: json['is_active'] as bool,
  createdAt: DateTime.parse(json['created_at'] as String),
  message: json['message'] as String?,
);

Map<String, dynamic> _$$TextUpdateResponseImplToJson(
  _$TextUpdateResponseImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'user_id': instance.userId,
  'text': instance.text,
  'encryption_type': _$EncryptionTypeEnumMap[instance.encryptionType]!,
  'is_active': instance.isActive,
  'created_at': instance.createdAt.toIso8601String(),
  'message': instance.message,
};

const _$EncryptionTypeEnumMap = {
  EncryptionType.rsa: 'rsa',
  EncryptionType.grasshopper: 'grasshopper',
};
