import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/app_assets.dart';
import '../../../routing/app_router.dart';

@RoutePage()
class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    unawaited(
      Future<void>.delayed(const Duration(seconds: 1)).then((_) async {
        if (!context.mounted) return;
        unawaited(context.router.replace(const LoginRoute()));
      }),
    );
    return Scaffold(
      body: Center(
        child: Hero(
          tag: AppAssets.logo,
          child: Image.asset(
            AppAssets.logo,
            height: MediaQuery.of(context).size.height / 2,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}
