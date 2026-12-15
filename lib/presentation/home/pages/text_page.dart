import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/types/encryption_type.dart';
import '../../../di/hash_clash_di.dart';
import '../providers/text/text_state.dart';

@RoutePage()
class TextPage extends ConsumerStatefulWidget {
  const TextPage({super.key});

  @override
  ConsumerState<TextPage> createState() => _TextPageState();
}

class _TextPageState extends ConsumerState<TextPage> {
  final TextEditingController _textController = TextEditingController();
  late final FocusNode _focusNode;
  EncryptionType _encryptionType = EncryptionType.grasshopper;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _focusNode.requestFocus();
    final textState = ref.read(HashClashDi.textProvider);
    textState.whenOrNull(
      adding: (text) {
        setValues(text.text, text.encryptionType);
      },
      updating: (text) {
        setValues(text.text, text.encryptionType);
      },
    );
  }

  @override
  void dispose() {
    _textController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void setValues(String text, EncryptionType encryptionType) {
    _encryptionType = encryptionType;
    _textController.text = text;
  }

  @override
  Widget build(BuildContext context) {
    final textState = ref.watch(HashClashDi.textProvider);

    ref.listen<TextState>(HashClashDi.textProvider, (prev, next) {
      next.whenOrNull(
        adding: (text) {
          setValues(text.text, text.encryptionType);
          setState(() {});
        },
        updating: (text) {
          setValues(text.text, text.encryptionType);
          setState(() {});
        },
      );
    });

    return Scaffold(
      appBar: AppBar(
        title: Text(
          textState.map(
            idle: (_) => 'Текст',
            loading: (_) => 'Загрузка...',
            adding: (_) => 'Новый текст',
            updating: (_) => 'Редактирование',
          ),
        ),
      ),
      body: textState.map(
        idle: (_) => const Center(child: CircularProgressIndicator()),
        loading: (_) => const Center(child: CircularProgressIndicator()),
        adding: (_) => _buildForm(isEditing: false),
        updating: (_) => _buildForm(isEditing: true),
      ),
    );
  }

  Widget _buildForm({required bool isEditing}) => Padding(
    padding: const EdgeInsets.all(16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (ref
                .watch(HashClashDi.textProvider)
                .mapOrNull(updating: (t) => !t.text.isActive) ==
            true)
          Container(
            width: double.infinity,
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.orange.withValues(alpha: 0.15),
              border: Border.all(color: Colors.orange),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Text(
              'Текст удалён. Редактирование и удаление недоступны.',
            ),
          ),
        DropdownButtonFormField<EncryptionType>(
          value: _encryptionType,
          decoration: const InputDecoration(labelText: 'Тип шифрования'),
          items: EncryptionType.values
              .map((e) => DropdownMenuItem(value: e, child: Text(e.name)))
              .toList(),
          onChanged:
              (ref
                      .watch(HashClashDi.textProvider)
                      .mapOrNull(updating: (t) => !t.text.isActive) ==
                  true)
              ? null
              : (val) {
                  if (val == null) return;
                  setState(() => _encryptionType = val);
                  ref
                      .read(HashClashDi.textProvider.notifier)
                      .setEncryptionType(val);
                },
        ),
        const SizedBox(height: 12),
        Flexible(
          child: TextField(
            focusNode: _focusNode,
            controller: _textController,
            expands: true,
            maxLines: null,
            minLines: null,
            maxLength: 250,
            keyboardType: TextInputType.multiline,
            decoration: const InputDecoration(border: InputBorder.none),
            enabled:
                !(ref
                        .watch(HashClashDi.textProvider)
                        .mapOrNull(updating: (t) => !t.text.isActive) ??
                    false),
            readOnly:
                ref
                    .watch(HashClashDi.textProvider)
                    .mapOrNull(updating: (t) => !t.text.isActive) ??
                false,
            onChanged: (value) =>
                ref.read(HashClashDi.textProvider.notifier).setText(value),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed:
                    (isEditing &&
                        (ref
                                .watch(HashClashDi.textProvider)
                                .mapOrNull(updating: (t) => !t.text.isActive) ??
                            false))
                    ? null
                    : () async {
                        final ok = isEditing
                            ? await ref
                                  .read(HashClashDi.textProvider.notifier)
                                  .updateText()
                            : await ref
                                  .read(HashClashDi.textProvider.notifier)
                                  .createText();
                        if (!mounted) return;
                        if (ok) {
                          Navigator.of(context).pop(true);
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Не удалось сохранить текст. Попробуйте ещё раз.',
                              ),
                            ),
                          );
                        }
                      },
                icon: const Icon(Icons.save),
                label: Text(isEditing ? 'Сохранить' : 'Создать'),
              ),
            ),
            if (isEditing) ...[
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                  ),
                  onPressed:
                      (ref
                              .watch(HashClashDi.textProvider)
                              .mapOrNull(updating: (t) => !t.text.isActive) ??
                          false)
                      ? null
                      : () async {
                          final userId = ref
                              .read(HashClashDi.profileProvider)
                              .mapOrNull(user: (u) => u.id);
                          final text = ref
                              .read(HashClashDi.textProvider)
                              .mapOrNull(updating: (t) => t.text);
                          if (userId == null || text == null) return;
                          await ref
                              .read(HashClashDi.textProvider.notifier)
                              .deleteText(id: text.id, userId: userId);
                          if (!mounted) return;
                          Navigator.of(context).pop(true);
                        },
                  icon: const Icon(Icons.delete),
                  label: const Text('Удалить'),
                ),
              ),
            ],
          ],
        ),
      ],
    ),
  );
}
