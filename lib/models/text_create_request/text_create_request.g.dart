// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'text_create_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TextCreateRequestImpl _$$TextCreateRequestImplFromJson(
  Map<String, dynamic> json,
) => _$TextCreateRequestImpl(
  userId: (json['user_id'] as num).toInt(),
  encryptionType: $enumDecode(_$EncryptionTypeEnumMap, json['encryption_type']),
  text: json['text'] as String,
);

Map<String, dynamic> _$$TextCreateRequestImplToJson(
  _$TextCreateRequestImpl instance,
) => <String, dynamic>{
  'user_id': instance.userId,
  'encryption_type': _$EncryptionTypeEnumMap[instance.encryptionType]!,
  'text': instance.text,
};

const _$EncryptionTypeEnumMap = {
  EncryptionType.rsa: 'rsa',
  EncryptionType.grasshopper: 'grasshopper',
};
