import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/theme/constants/constants.dart';
import '../../../core/theme/constants/types.dart';
import '../../../core/utils/ui_utils.dart';
import '../../../core/widgets/buttons/main_button.dart';

@RoutePage()
class RegistrationScreen extends ConsumerStatefulWidget {
  const RegistrationScreen({super.key});

  @override
  ConsumerState<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends ConsumerState<RegistrationScreen> {
  late final TextEditingController _usernameController;
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  bool _emailIsValid = true;
  bool _passwordIsValid = true;
  bool _obscurePassword = true;

  @override
  void initState() {
    super.initState();
    _usernameController = TextEditingController();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
  }

  bool isValidEmail(String email) {
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9.!#$%&’*+/=?^_`{|}~-]+@[a-zA-Z0-9-]+(?:\.[a-zA-Z0-9-]+)*$',
    );
    return emailRegex.hasMatch(email);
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
    _emailIsValid = isValidEmail(_emailController.text);
    _passwordIsValid = isStrongPassword(_passwordController.text);
    setState(() {});
    return _emailIsValid && _passwordIsValid;
  }

  final _border = OutlineInputBorder(
    borderRadius: BorderRadius.circular(16),
    borderSide: const BorderSide(color: TopGColors.primary),
  );

  @override
  Widget build(BuildContext context) {
    final emailBorder = _border.copyWith(
      borderSide: BorderSide(
        color: _emailIsValid ? TopGColors.primary : TopGColors.yRed,
      ),
    );
    final passwordBorder = _border.copyWith(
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
            mainAxisAlignment: MainAxisAlignment.center,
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
                controller: _usernameController,
                decoration: InputDecoration(
                  border: _border,
                  enabledBorder: _border,
                  focusedBorder: _border,
                  disabledBorder: _border,
                  errorBorder: _border,
                  focusedErrorBorder: _border,
                  labelText: 'Имя пользователя',
                  labelStyle: const TextStyle(color: TopGColors.primary),
                ),
                style: const TextStyle(fontSize: 20),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: _emailController,
                decoration: InputDecoration(
                  border: emailBorder,
                  enabledBorder: emailBorder,
                  focusedBorder: emailBorder,
                  disabledBorder: emailBorder,
                  errorBorder: emailBorder,
                  focusedErrorBorder: emailBorder,
                  labelText: 'E-mail',
                  labelStyle: TextStyle(
                    color: _emailIsValid ? TopGColors.primary : TopGColors.yRed,
                  ),
                ),
                style: const TextStyle(fontSize: 20),
              ),
              if (!_emailIsValid) ...[
                const SizedBox(height: 5),
                const Text(
                  'Некорректный E-mail',
                  style: TextStyle(color: TopGColors.yRed),
                ),
              ],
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
                  'Зарегистрироваться',
                  style: TextStyle(
                    color: TopGType.regular.resolveColor(context),
                    fontSize: 24,
                  ),
                ),
                onPressed: () async {
                  if (!_validCreds()) {
                    return;
                  }
                },
                type: TopGType.knowledge,
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
