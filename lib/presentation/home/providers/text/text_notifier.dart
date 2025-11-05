import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/widgets/types/encryption_type.dart';
import '../../../../models/text/text_model.dart';
import '../../../../models/text_create_request/text_create_request.dart';
import '../../../../models/text_update_request/text_update_request.dart';
import '../../../../repositories/texts_repository.dart';
import 'text_state.dart';

class TextNotifier extends StateNotifier<TextState> {
  final TextsRepository _textsRepository;
  TextNotifier({required TextsRepository textsRepository})
    : _textsRepository = textsRepository,
      super(const TextState.idle());

  void startAdding(int userId) => state = TextState.adding(
    text: TextModel(
      id: 0,
      userId: userId,
      encryptionType: EncryptionType.grasshopper,
      text: '',
      isActive: true,
    ),
  );

  void setEncryptionType(EncryptionType encryptionType) {
    state.maybeWhen(
      orElse: () {},
      adding: (textModel) => state = TextState.adding(
        text: textModel.copyWith(encryptionType: encryptionType),
      ),
      updating: (textModel) => state = TextState.updating(
        text: textModel.copyWith(encryptionType: encryptionType),
      ),
    );
  }

  void setText(String text) {
    state.maybeWhen(
      orElse: () {},
      adding: (textModel) =>
          state = TextState.adding(text: textModel.copyWith(text: text)),
      updating: (textModel) =>
          state = TextState.updating(text: textModel.copyWith(text: text)),
    );
  }

  Future<bool> createText() async => state.maybeWhen(
    orElse: () async => false,
    adding: (textModel) async {
      final result = await _textsRepository.createText(
        textCreateRequest: TextCreateRequest(
          userId: textModel.userId,
          encryptionType: textModel.encryptionType,
          text: textModel.text,
        ),
      );

      return result.when(
        success: (text) {
          state = TextState.updating(
            text: TextModel(
              id: text.id,
              userId: text.userId,
              encryptionType: text.encryptionType,
              text: textModel.text,
            ),
          );
          return true;
        },
        error: (error) {
          state = const TextState.idle();
          return false;
        },
      );
    },
  );

  Future<bool> updateText() async => state.maybeWhen(
    orElse: () async => false,
    updating: (textModel) async {
      final result = await _textsRepository.updateText(
        textId: textModel.id,
        userId: textModel.userId,
        textUpdateRequest: TextUpdateRequest(
          id: textModel.id,
          encryptionType: textModel.encryptionType,
          text: textModel.text,
        ),
      );

      return result.when(
        success: (text) {
          state = TextState.updating(
            text: TextModel(
              id: text.id,
              userId: text.userId,
              encryptionType: text.encryptionType,
              text: textModel.text,
            ),
          );
          return true;
        },
        error: (error) {
          state = const TextState.idle();
          return false;
        },
      );
    },
  );

  Future<void> fetchText({required int id, required int userId}) async {
    final result = await _textsRepository.fetchText(textId: id, userId: userId);

    result.when(
      success: (text) => state = TextState.updating(text: text),
      error: (error) => state = const TextState.idle(),
    );
  }

  Future<void> deleteText({required int id, required int userId}) async {
    final result = await _textsRepository.deleteText(
      textId: id,
      userId: userId,
    );

    result.when(
      success: (text) => state = const TextState.idle(),
      error: (error) => state = const TextState.idle(),
    );
  }
}
