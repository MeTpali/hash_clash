import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../models/text/text_model.dart';

part 'text_state.freezed.dart';

@freezed
class TextState with _$TextState {
  const factory TextState.idle() = IdleTextState;
  const factory TextState.loading() = LoadingTextState;
  const factory TextState.adding({required TextModel text}) = AddingTextState;
  const factory TextState.updating({required TextModel text}) =
      UpdatingTextState;
}
