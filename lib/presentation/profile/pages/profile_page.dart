import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:barcode/barcode.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/theme/constants/constants.dart';
import '../../../core/widgets/types/user_type.dart';
import '../../../di/hash_clash_di.dart';
import '../../../routing/app_router.dart';
import '../widgets/logout_dialog.dart';
import 'empty_profile.dart';

@RoutePage()
class ProfilePage extends ConsumerStatefulWidget {
  const ProfilePage({super.key});

  @override
  ConsumerState<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends ConsumerState<ProfilePage> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final profileState = ref.watch(HashClashDi.profileProvider);
    final isMobile = MediaQuery.of(context).size.width < 600;

    return Scaffold(
      appBar: AppBar(
        bottom: PreferredSize(
          preferredSize: Size(MediaQuery.of(context).size.width, 1),
          child: const Divider(height: 1, thickness: 1),
        ),
        title: const Text('Профиль'),
        actions: [
          IconButton(
            tooltip: 'Обновить',
            onPressed: () async =>
                ref.read(HashClashDi.profileProvider.notifier).tryFetchUser(),
            icon: const Icon(Icons.refresh),
          ),
          Center(
            child: Hero(
              tag: AppAssets.logo,
              child: Image.asset(AppAssets.logo),
            ),
          ),
        ],
      ),
      body: profileState.map(
        idle: (_) => const EmptyProfile(),
        user: (user) => RefreshIndicator.adaptive(
          onRefresh: () async =>
              ref.read(HashClashDi.profileProvider.notifier).tryFetchUser(),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (isMobile) ...[
                          Center(
                            child: CircleAvatar(
                              radius: 40,
                              backgroundColor: TopGColors.primary,
                              child: Text(
                                user.username[0].toUpperCase(),
                                style: const TextStyle(
                                  fontSize: 32,
                                  color: TopGColors.secondary,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          Center(
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      user.username,
                                      style: const TextStyle(
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    if (user.type == UserType.admin)
                                      const Text(
                                        ' (Admin)',
                                        style: TextStyle(
                                          fontSize: 24,
                                          fontWeight: FontWeight.bold,

                                          color: Colors.red,
                                        ),
                                      ),
                                  ],
                                ),
                                const SizedBox(height: 8),

                                if (user.email == null)
                                  Theme(
                                    data: ThemeData(
                                      colorScheme: ColorScheme.fromSeed(
                                        seedColor: Colors.green,
                                      ),
                                    ),
                                    child: ElevatedButton(
                                      onPressed: () async =>
                                          _showEmailDialog(context, ref),
                                      child: const Text('Указать почту'),
                                    ),
                                  ),
                                if (user.email != null)
                                  Text(
                                    user.email!,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      color: Colors.grey,
                                    ),
                                  ),
                                if (user.email != null &&
                                    !user.isEmailConfirmed)
                                  Theme(
                                    data: ThemeData(
                                      colorScheme: ColorScheme.fromSeed(
                                        seedColor: Colors.red,
                                      ),
                                    ),
                                    child: ElevatedButton(
                                      onPressed: () async {
                                        await ref
                                            .read(
                                              HashClashDi
                                                  .profileProvider
                                                  .notifier,
                                            )
                                            .sendEmailConfirmation();
                                        if (!context.mounted) return;
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          const SnackBar(
                                            content: Text(
                                              'Письмо для подтверждения отправлено',
                                            ),
                                          ),
                                        );
                                      },
                                      child: const Text(
                                        'Отправить подтверждение на почту',
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ] else ...[
                          Row(
                            children: [
                              CircleAvatar(
                                radius: 40,
                                backgroundColor: TopGColors.primary,
                                child: Text(
                                  user.username[0].toUpperCase(),
                                  style: const TextStyle(
                                    fontSize: 32,
                                    color: TopGColors.secondary,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          user.username,
                                          style: const TextStyle(
                                            fontSize: 24,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        if (user.type == UserType.admin)
                                          const Text(
                                            ' (Admin)',
                                            style: TextStyle(
                                              fontSize: 24,
                                              fontWeight: FontWeight.bold,

                                              color: Colors.red,
                                            ),
                                          ),
                                      ],
                                    ),
                                    const SizedBox(height: 8),
                                    Row(
                                      children: [
                                        if (user.email == null)
                                          ElevatedButton(
                                            onPressed: () async =>
                                                _showEmailDialog(context, ref),
                                            child: const Text('Указать почту'),
                                          ),
                                        if (user.email != null)
                                          Text(
                                            user.email!,
                                            style: const TextStyle(
                                              fontSize: 16,
                                              color: Colors.grey,
                                            ),
                                          ),
                                        if (user.email != null &&
                                            !user.isEmailConfirmed)
                                          Padding(
                                            padding: const EdgeInsets.only(
                                              left: 12,
                                            ),
                                            child: ElevatedButton(
                                              onPressed: () async {
                                                await ref
                                                    .read(
                                                      HashClashDi
                                                          .profileProvider
                                                          .notifier,
                                                    )
                                                    .sendEmailConfirmation();
                                                if (!context.mounted) return;
                                                ScaffoldMessenger.of(
                                                  context,
                                                ).showSnackBar(
                                                  const SnackBar(
                                                    content: Text(
                                                      'Письмо для подтверждения отправлено',
                                                    ),
                                                  ),
                                                );
                                              },
                                              child: const Text(
                                                'Отправить подтверждение на почту',
                                              ),
                                            ),
                                          ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                        const SizedBox(height: 16),
                        if (!user.isTotpConfirmed)
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () async =>
                                  _showTotpDialog(context, ref),
                              child: const Text('Включить 2FA (TOTP)'),
                            ),
                          ),
                        const Divider(),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: () async =>
                                _showLogoutDialog(context, ref),
                            icon: const Icon(Icons.logout),
                            label: const Text('Выйти'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red,
                              foregroundColor: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _showLogoutDialog(BuildContext context, WidgetRef ref) async {
    final shouldLogout = await showDialog<bool>(
      context: context,
      builder: (context) => const LogoutDialog(),
    );

    if (shouldLogout != true || !context.mounted) {
      return;
    }

    await ref.watch(HashClashDi.authProvider.notifier).logout();
    if (!context.mounted) return;
    await context.router.replaceAll([const AuthRoute()]);
  }

  Future<void> _showEmailDialog(BuildContext context, WidgetRef ref) async {
    _emailController.clear();
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Добавить почту'),
        content: TextField(
          controller: _emailController,
          keyboardType: TextInputType.emailAddress,
          decoration: const InputDecoration(
            labelText: 'Email',
            hintText: 'example@mail.com',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Отмена'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Сохранить'),
          ),
        ],
      ),
    );
    if (result == true) {
      final email = _emailController.text.trim();
      if (email.isEmpty) return;
      await ref
          .read(HashClashDi.profileProvider.notifier)
          .addEmail(email: email);
      await ref.read(HashClashDi.profileProvider.notifier).tryFetchUser();
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Почта добавлена. Проверьте почту для кода.'),
        ),
      );
    }
  }

  // Email confirmation is now just a one-click server-side action.

  Future<void> _showTotpDialog(BuildContext context, WidgetRef ref) async {
    String? totpUri;
    final codeController = TextEditingController();
    totpUri = await ref
        .read(HashClashDi.profileProvider.notifier)
        .generateTotp();
    if (!context.mounted) return;
    final result = await showDialog<bool>(
      context: context,
      builder: (context) {
        final uri = totpUri;
        return AlertDialog(
          title: const Text('Включение 2FA (TOTP)'),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Добавьте TOTP в приложение-авторизатор (Google Authenticator и т.д.).',
                ),
                const SizedBox(height: 8),
                if (uri != null) ...[
                  SvgPicture.string(
                    Barcode.qrCode().toSvg(
                      uri,
                      drawText: false,
                      height: 200,
                      width: 200,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextButton.icon(
                    onPressed: () async {
                      await Clipboard.setData(ClipboardData(text: uri));
                      if (!context.mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('URI скопирован')),
                      );
                    },
                    icon: const Icon(Icons.copy),
                    label: const Text('Скопировать URI'),
                  ),
                ] else ...[
                  const Text(
                    'Не удалось сгенерировать TOTP. Попробуйте позже.',
                  ),
                ],
                const SizedBox(height: 12),
                TextField(
                  controller: codeController,
                  keyboardType: TextInputType.number,
                  maxLength: 6,
                  decoration: const InputDecoration(
                    labelText: 'Код из приложения',
                    counterText: '',
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Отмена'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Подтвердить'),
            ),
          ],
        );
      },
    );
    if (result == true) {
      final code = codeController.text.trim();
      if (code.length != 6) return;
      await ref
          .read(HashClashDi.profileProvider.notifier)
          .confirmTotp(code: code);
      await ref.read(HashClashDi.profileProvider.notifier).tryFetchUser();
      if (!context.mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('2FA успешно включена.')));
    }
  }
}
