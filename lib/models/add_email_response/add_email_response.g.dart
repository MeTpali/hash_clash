// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_email_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AddEmailResponseImpl _$$AddEmailResponseImplFromJson(
  Map<String, dynamic> json,
) => _$AddEmailResponseImpl(
  userId: (json['user_id'] as num).toInt(),
  email: json['email'] as String,
  message: json['message'] as String?,
);

Map<String, dynamic> _$$AddEmailResponseImplToJson(
  _$AddEmailResponseImpl instance,
) => <String, dynamic>{
  'user_id': instance.userId,
  'email': instance.email,
  'message': instance.message,
};
