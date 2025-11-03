import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/theme/constants/constants.dart';
import '../../../core/theme/constants/types.dart';
import '../../../core/utils/ui_utils.dart';
import '../../../core/widgets/buttons/main_button.dart';
import '../../../di/hash_clash_di.dart';
import '../../../routing/app_router.dart';
import '../widgets/email_verification_dialog.dart';
import '../widgets/totp_verification_dialog.dart';

@RoutePage()
class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  late final TextEditingController _loginController;
  late final TextEditingController _passwordController;
  bool _passwordIsValid = true;
  bool _obscurePassword = true;

  @override
  void initState() {
    super.initState();
    _loginController = TextEditingController();
    _passwordController = TextEditingController();
  }

  bool isStrongPassword(String password) {
    // Минимум 8 символов
    if (password.length < 8) return false;

    // Содержит хотя бы одну цифру
    final hasNumber = RegExp(r'[0-9]').hasMatch(password);
    // Содержит хотя бы одну букву в верхнем регистре
    final hasUpper = RegExp(r'[A-Z]').hasMatch(password);
    // Содержит хотя бы одну букву в нижнем регистре
    final hasLower = RegExp(r'[a-z]').hasMatch(password);
    // Содержит хотя бы один специальный символ
    final hasSpecial = RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(password);

    return hasNumber && hasUpper && hasLower && hasSpecial;
  }

  bool _validCreds() {
    _passwordIsValid = isStrongPassword(_passwordController.text);
    setState(() {});
    return _passwordIsValid;
  }

  Future<void> _handleAuthState(BuildContext context, WidgetRef ref) async {
    final authState = ref.read(HashClashDi.authProvider);

    await authState.whenOrNull(
      emailVerificationRequired: (userId, email, totpEnabled) async {
        final result = await showDialog<bool>(
          context: context,
          barrierDismissible: false,
          builder: (context) =>
              EmailVerificationDialog(email: email, userId: userId),
        );

        if (result == true && context.mounted) {
          // После успешной верификации email проверяем нужен ли TOTP
          final newAuthState = ref.read(HashClashDi.authProvider);
          await newAuthState.whenOrNull(
            totpVerificationRequired: (userId) async {
              final totpResult = await showDialog<bool>(
                context: context,
                barrierDismissible: false,
                builder: (context) => TotpVerificationDialog(userId: userId),
              );

              if (totpResult == true && context.mounted) {
                await context.router.replaceAll([const HomeRoute()]);
              }
            },
            sighnedIn: (_) async {
              await context.router.replaceAll([const HomeRoute()]);
            },
          );
        }
      },
      totpVerificationRequired: (userId) async {
        final result = await showDialog<bool>(
          context: context,
          barrierDismissible: false,
          builder: (context) => TotpVerificationDialog(userId: userId),
        );

        if (result == true && context.mounted) {
          await context.router.replaceAll([const HomeRoute()]);
        }
      },
      sighnedIn: (_) async {
        await context.router.replaceAll([const HomeRoute()]);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final loginBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: const BorderSide(color: TopGColors.primary),
    );
    final passwordBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(
        color: _passwordIsValid ? TopGColors.primary : TopGColors.yRed,
      ),
    );
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: UiUtils.contentPadding(MediaQuery.of(context)),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Hero(
                    tag: AppAssets.logo,
                    child: Image.asset(
                      AppAssets.logo,
                      height: MediaQuery.of(context).size.height / 5,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
              TextField(
                controller: _loginController,
                decoration: InputDecoration(
                  border: loginBorder,
                  enabledBorder: loginBorder,
                  focusedBorder: loginBorder,
                  disabledBorder: loginBorder,
                  errorBorder: loginBorder,
                  focusedErrorBorder: loginBorder,
                  labelText: 'Имя пользователя',
                  labelStyle: const TextStyle(color: TopGColors.primary),
                ),
                style: const TextStyle(fontSize: 20),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: _passwordController,
                obscureText: _obscurePassword,
                decoration: InputDecoration(
                  border: passwordBorder,
                  enabledBorder: passwordBorder,
                  focusedBorder: passwordBorder,
                  disabledBorder: passwordBorder,
                  errorBorder: passwordBorder,
                  focusedErrorBorder: passwordBorder,
                  labelText: 'Пароль',
                  labelStyle: TextStyle(
                    color: _passwordIsValid
                        ? TopGColors.primary
                        : TopGColors.yRed,
                  ),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscurePassword
                          ? Icons.visibility
                          : Icons.visibility_off,
                      color: TopGColors.primary,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscurePassword = !_obscurePassword;
                      });
                    },
                  ),
                ),
                style: const TextStyle(fontSize: 20),
              ),
              if (!_passwordIsValid) ...[
                const SizedBox(height: 5),
                const Text('''Пароль должен содержать:
        - Минимум 8 символов
        - Цифры
        - Заглавные и строчные буквы
        - Специальные символы''', style: TextStyle(color: TopGColors.yRed)),
              ],
              const SizedBox(height: 15),
              MainButton(
                height: 50,
                title: Text(
                  'Вход',
                  style: TextStyle(
                    color: TopGType.regular.resolveColor(context),
                    fontSize: 24,
                  ),
                ),
                onPressed: () async {
                  if (!_validCreds()) {
                    return;
                  }
                  final result = await ref
                      .read(HashClashDi.authProvider.notifier)
                      .signIn(
                        login: _loginController.text.trim(),
                        password: _passwordController.text.trim(),
                      );
                  await result.mapOrNull(
                    success: (_) async => _handleAuthState(context, ref),
                  );
                },
                type: TopGType.knowledge,
              ),
              const SizedBox(height: 5),
              MainButton(
                height: 50,
                title: Text(
                  'Регистрация',
                  style: TextStyle(
                    color: TopGType.regular.resolveColor(context),
                    fontSize: 24,
                  ),
                ),
                onPressed: () async =>
                    context.router.push(const RegistrationRoute()),
                type: TopGType.statistics,
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _loginController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
