import 'package:freezed_annotation/freezed_annotation.dart';

part 'text_delete_response.freezed.dart';
part 'text_delete_response.g.dart';

@freezed
class TextDeleteResponse with _$TextDeleteResponse {
  const factory TextDeleteResponse({
    @JsonKey(name: 'id') required int id,
    @JsonKey(name: 'message') String? message,
  }) = _TextDeleteResponse;

  factory TextDeleteResponse.fromJson(Map<String, dynamic> json) =>
      _$TextDeleteResponseFromJson(json);
}
