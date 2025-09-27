// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'totp_confirm_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TotpConfirmRequestImpl _$$TotpConfirmRequestImplFromJson(
  Map<String, dynamic> json,
) => _$TotpConfirmRequestImpl(
  userId: (json['user_id'] as num).toInt(),
  code: json['code'] as String,
);

Map<String, dynamic> _$$TotpConfirmRequestImplToJson(
  _$TotpConfirmRequestImpl instance,
) => <String, dynamic>{'user_id': instance.userId, 'code': instance.code};
