import 'package:freezed_annotation/freezed_annotation.dart';

import '../text/text_model.dart';

part 'text_list_response.freezed.dart';
part 'text_list_response.g.dart';

@freezed
class TextListResponse with _$TextListResponse {
  const factory TextListResponse({
    @JsonKey(name: 'texts') required List<TextModel> texts,
    @JsonKey(name: 'total_count') required int totalCount,
    @JsonKey(name: 'message') String? message,
  }) = _TextListResponse;

  factory TextListResponse.fromJson(Map<String, dynamic> json) =>
      _$TextListResponseFromJson(json);
}
