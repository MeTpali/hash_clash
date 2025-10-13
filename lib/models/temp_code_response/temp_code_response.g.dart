// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'temp_code_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TempCodeResponseImpl _$$TempCodeResponseImplFromJson(
  Map<String, dynamic> json,
) => _$TempCodeResponseImpl(
  success: json['success'] as bool,
  message: json['message'] as String,
  expiresAt: json['expires_at'] as String?,
);

Map<String, dynamic> _$$TempCodeResponseImplToJson(
  _$TempCodeResponseImpl instance,
) => <String, dynamic>{
  'success': instance.success,
  'message': instance.message,
  'expires_at': instance.expiresAt,
};
