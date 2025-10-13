import 'package:flutter/material.dart';

class LogoutDialog extends StatelessWidget {
  const LogoutDialog({super.key});

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('Подтверждение'),
    content: const Text('Вы уверены, что хотите выйти из аккаунта?'),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context, false),
        child: const Text('Отмена'),
      ),
      TextButton(
        onPressed: () => Navigator.pop(context, true),
        child: const Text('Выйти', style: TextStyle(color: Colors.red)),
      ),
    ],
  );
}
