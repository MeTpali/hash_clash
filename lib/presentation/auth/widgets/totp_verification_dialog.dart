import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/constants/constants.dart';
import '../../../core/theme/constants/types.dart';
import '../../../core/widgets/buttons/main_button.dart';
import '../../../di/hash_clash_di.dart';

class TotpVerificationDialog extends ConsumerStatefulWidget {
  final int userId;

  const TotpVerificationDialog({required this.userId, super.key});

  @override
  ConsumerState<TotpVerificationDialog> createState() =>
      _TotpVerificationDialogState();
}

class _TotpVerificationDialogState
    extends ConsumerState<TotpVerificationDialog> {
  late final TextEditingController _codeController;
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _codeController = TextEditingController();
  }

  Future<void> _verifyCode() async {
    if (_codeController.text.trim().isEmpty) {
      setState(() {
        _errorMessage = 'Введите код из приложения аутентификатора';
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    final result = await ref
        .read(HashClashDi.authProvider.notifier)
        .completeTotpVerification(code: _codeController.text.trim());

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
    title: const Text('Двухфакторная аутентификация'),
    content: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Введите код из приложения аутентификатора:',
          style: TextStyle(fontSize: 16),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: _codeController,
          decoration: InputDecoration(
            labelText: 'Код аутентификатора',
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
