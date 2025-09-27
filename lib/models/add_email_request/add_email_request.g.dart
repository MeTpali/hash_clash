// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_email_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AddEmailRequestImpl _$$AddEmailRequestImplFromJson(
  Map<String, dynamic> json,
) => _$AddEmailRequestImpl(
  userId: (json['user_id'] as num).toInt(),
  email: json['email'] as String,
);

Map<String, dynamic> _$$AddEmailRequestImplToJson(
  _$AddEmailRequestImpl instance,
) => <String, dynamic>{'user_id': instance.userId, 'email': instance.email};
