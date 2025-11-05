import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../models/text/text_model.dart';

part 'texts_state.freezed.dart';

@freezed
class TextsState with _$TextsState {
  const factory TextsState({@Default([]) List<TextModel> texts}) = _TextsState;
}
