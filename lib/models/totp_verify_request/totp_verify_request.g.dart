// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'totp_verify_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TotpVerifyRequestImpl _$$TotpVerifyRequestImplFromJson(
  Map<String, dynamic> json,
) => _$TotpVerifyRequestImpl(
  userId: (json['user_id'] as num).toInt(),
  code: json['code'] as String,
);

Map<String, dynamic> _$$TotpVerifyRequestImplToJson(
  _$TotpVerifyRequestImpl instance,
) => <String, dynamic>{'user_id': instance.userId, 'code': instance.code};
