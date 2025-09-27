// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'text_create_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TextCreateResponseImpl _$$TextCreateResponseImplFromJson(
  Map<String, dynamic> json,
) => _$TextCreateResponseImpl(
  id: (json['id'] as num).toInt(),
  userId: (json['user_id'] as num).toInt(),
  encryptionType: $enumDecode(_$EncryptionTypeEnumMap, json['encryption_type']),
  createdAt: DateTime.parse(json['created_at'] as String),
  message: json['message'] as String?,
);

Map<String, dynamic> _$$TextCreateResponseImplToJson(
  _$TextCreateResponseImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'user_id': instance.userId,
  'encryption_type': _$EncryptionTypeEnumMap[instance.encryptionType]!,
  'created_at': instance.createdAt.toIso8601String(),
  'message': instance.message,
};

const _$EncryptionTypeEnumMap = {
  EncryptionType.rsa: 'rsa',
  EncryptionType.grasshopper: 'grasshopper',
};
