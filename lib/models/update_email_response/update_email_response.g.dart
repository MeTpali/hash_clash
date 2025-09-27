// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_email_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UpdateEmailResponseImpl _$$UpdateEmailResponseImplFromJson(
  Map<String, dynamic> json,
) => _$UpdateEmailResponseImpl(
  userId: (json['user_id'] as num).toInt(),
  email: json['email'] as String,
  message: json['message'] as String?,
);

Map<String, dynamic> _$$UpdateEmailResponseImplToJson(
  _$UpdateEmailResponseImpl instance,
) => <String, dynamic>{
  'user_id': instance.userId,
  'email': instance.email,
  'message': instance.message,
};
