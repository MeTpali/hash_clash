// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserResponseImpl _$$UserResponseImplFromJson(Map<String, dynamic> json) =>
    _$UserResponseImpl(
      id: (json['id'] as num).toInt(),
      username: json['username'] as String,
      userType: $enumDecode(_$UserTypeEnumMap, json['user_type']),
      isEmailConfirmed: json['is_email_confirmed'] as bool,
      isTotpConfirmed: json['is_totp_confirmed'] as bool,
      isActive: json['is_active'] as bool,
      email: json['email'] as String?,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$$UserResponseImplToJson(_$UserResponseImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'username': instance.username,
      'user_type': _$UserTypeEnumMap[instance.userType]!,
      'is_email_confirmed': instance.isEmailConfirmed,
      'is_totp_confirmed': instance.isTotpConfirmed,
      'is_active': instance.isActive,
      'email': instance.email,
      'created_at': instance.createdAt?.toIso8601String(),
    };

const _$UserTypeEnumMap = {UserType.simple: 'simple', UserType.admin: 'admin'};
