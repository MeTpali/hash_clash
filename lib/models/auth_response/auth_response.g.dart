// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AuthResponseImpl _$$AuthResponseImplFromJson(Map<String, dynamic> json) =>
    _$AuthResponseImpl(
      userId: (json['user_id'] as num).toInt(),
      message: json['message'] as String?,
      email: json['email'] as String?,
      totpEnabled: json['totp_enabled'] as bool? ?? false,
    );

Map<String, dynamic> _$$AuthResponseImplToJson(_$AuthResponseImpl instance) =>
    <String, dynamic>{
      'user_id': instance.userId,
      'message': instance.message,
      'email': instance.email,
      'totp_enabled': instance.totpEnabled,
    };
