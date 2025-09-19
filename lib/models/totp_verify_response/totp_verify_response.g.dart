// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'totp_verify_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TotpVerifyResponseImpl _$$TotpVerifyResponseImplFromJson(
  Map<String, dynamic> json,
) => _$TotpVerifyResponseImpl(
  userId: (json['user_id'] as num).toInt(),
  verified: json['verified'] as bool,
  message: json['message'] as String?,
);

Map<String, dynamic> _$$TotpVerifyResponseImplToJson(
  _$TotpVerifyResponseImpl instance,
) => <String, dynamic>{
  'user_id': instance.userId,
  'verified': instance.verified,
  'message': instance.message,
};
