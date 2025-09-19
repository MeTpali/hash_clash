// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'totp_generate_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TotpGenerateResponseImpl _$$TotpGenerateResponseImplFromJson(
  Map<String, dynamic> json,
) => _$TotpGenerateResponseImpl(
  userId: (json['user_id'] as num).toInt(),
  totpUri: json['totp_uri'] as String,
  message: json['message'] as String?,
);

Map<String, dynamic> _$$TotpGenerateResponseImplToJson(
  _$TotpGenerateResponseImpl instance,
) => <String, dynamic>{
  'user_id': instance.userId,
  'totp_uri': instance.totpUri,
  'message': instance.message,
};
