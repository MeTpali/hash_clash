import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/constants/constants.dart';
import '../../../core/theme/constants/types.dart';
import '../../../core/widgets/buttons/main_button.dart';
import '../../../di/hash_clash_di.dart';

class EmailVerificationDialog extends ConsumerStatefulWidget {
  final String email;
  final int userId;

  const EmailVerificationDialog({
    required this.email,
    required this.userId,
    super.key,
  });

  @override
  ConsumerState<EmailVerificationDialog> createState() =>
      _EmailVerificationDialogState();
}

class _EmailVerificationDialogState
    extends ConsumerState<EmailVerificationDialog> {
  late final TextEditingController _codeController;
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _codeController = TextEditingController();
    // Автоматически отправляем код при открытии диалога
    unawaited(_sendCode());
  }

  Future<void> _sendCode() async {
    await ref
        .read(HashClashDi.authProvider.notifier)
        .sendEmailLoginCode(userId: widget.userId);
  }

  Future<void> _verifyCode() async {
    if (_codeController.text.trim().isEmpty) {
      setState(() {
        _errorMessage = 'Введите код подтверждения';
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    final result = await ref
        .read(HashClashDi.authProvider.notifier)
        .completeEmailVerification(code: _codeController.text.trim());

    result.when(
      success: (_) {
        if (mounted) {
          Navigator.of(context).pop(true);
        }
      },
      error: (error) {
        setState(() {
          _isLoading = false;
          _errorMessage = error;
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('Подтверждение email'),
    content: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'На адрес ${widget.email} отправлен код подтверждения. Введите его ниже:',
          style: const TextStyle(fontSize: 16),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: _codeController,
          decoration: InputDecoration(
            labelText: 'Код подтверждения',
            labelStyle: const TextStyle(color: TopGColors.primary),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: TopGColors.primary),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: TopGColors.primary),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: TopGColors.primary),
            ),
          ),
          style: const TextStyle(fontSize: 18),
          textAlign: TextAlign.center,
          maxLength: 6,
          keyboardType: TextInputType.number,
        ),
        if (_errorMessage != null) ...[
          const SizedBox(height: 8),
          Text(_errorMessage!, style: const TextStyle(color: TopGColors.yRed)),
        ],
      ],
    ),
    actions: [
      TextButton(
        onPressed: _isLoading ? null : () => Navigator.of(context).pop(false),
        child: const Text('Отмена'),
      ),
      TextButton(
        onPressed: _isLoading ? null : _sendCode,
        child: const Text('Отправить код повторно'),
      ),
      MainButton(
        height: 40,
        title: _isLoading
            ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : const Text('Подтвердить', style: TextStyle(fontSize: 16)),
        onPressed: _isLoading ? () {} : () => _verifyCode(),
        type: TopGType.knowledge,
      ),
    ],
  );

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }
}
