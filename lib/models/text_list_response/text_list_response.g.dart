// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'text_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TextListResponseImpl _$$TextListResponseImplFromJson(
  Map<String, dynamic> json,
) => _$TextListResponseImpl(
  texts: (json['texts'] as List<dynamic>)
      .map((e) => TextModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  totalCount: (json['total_count'] as num).toInt(),
  message: json['message'] as String?,
);

Map<String, dynamic> _$$TextListResponseImplToJson(
  _$TextListResponseImpl instance,
) => <String, dynamic>{
  'texts': instance.texts,
  'total_count': instance.totalCount,
  'message': instance.message,
};
