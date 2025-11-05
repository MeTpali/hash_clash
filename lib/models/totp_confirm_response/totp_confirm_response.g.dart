// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'totp_confirm_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TotpConfirmResponseImpl _$$TotpConfirmResponseImplFromJson(
  Map<String, dynamic> json,
) => _$TotpConfirmResponseImpl(
  userId: (json['user_id'] as num).toInt(),
  message: json['message'] as String,
);

Map<String, dynamic> _$$TotpConfirmResponseImplToJson(
  _$TotpConfirmResponseImpl instance,
) => <String, dynamic>{'user_id': instance.userId, 'message': instance.message};
