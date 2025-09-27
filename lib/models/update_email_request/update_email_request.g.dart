// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_email_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UpdateEmailRequestImpl _$$UpdateEmailRequestImplFromJson(
  Map<String, dynamic> json,
) => _$UpdateEmailRequestImpl(
  userId: (json['user_id'] as num).toInt(),
  email: json['email'] as String,
);

Map<String, dynamic> _$$UpdateEmailRequestImplToJson(
  _$UpdateEmailRequestImpl instance,
) => <String, dynamic>{'user_id': instance.userId, 'email': instance.email};
