// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'send_email_confirmation_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SendEmailConfirmationResponseImpl
_$$SendEmailConfirmationResponseImplFromJson(Map<String, dynamic> json) =>
    _$SendEmailConfirmationResponseImpl(
      userId: (json['user_id'] as num).toInt(),
      message: json['message'] as String?,
    );

Map<String, dynamic> _$$SendEmailConfirmationResponseImplToJson(
  _$SendEmailConfirmationResponseImpl instance,
) => <String, dynamic>{'user_id': instance.userId, 'message': instance.message};
