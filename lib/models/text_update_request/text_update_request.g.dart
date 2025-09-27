// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'text_update_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TextUpdateRequestImpl _$$TextUpdateRequestImplFromJson(
  Map<String, dynamic> json,
) => _$TextUpdateRequestImpl(
  id: (json['id'] as num).toInt(),
  encryptionType: $enumDecodeNullable(
    _$EncryptionTypeEnumMap,
    json['encryption_type'],
  ),
  text: json['text'] as String?,
  isActive: json['is_active'] as bool?,
);

Map<String, dynamic> _$$TextUpdateRequestImplToJson(
  _$TextUpdateRequestImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'encryption_type': _$EncryptionTypeEnumMap[instance.encryptionType],
  'text': instance.text,
  'is_active': instance.isActive,
};

const _$EncryptionTypeEnumMap = {
  EncryptionType.rsa: 'rsa',
  EncryptionType.grasshopper: 'grasshopper',
};
