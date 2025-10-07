import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/app_assets.dart';
import '../../../routing/app_router.dart';

@RoutePage()
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      leading: Hero(
        tag: AppAssets.logo,
        child: Image.asset(AppAssets.logo, fit: BoxFit.contain),
      ),
      actions: [
        IconButton(
          onPressed: () async => context.router.push(const ProfileRoute()),
          icon: const Icon(Icons.person_4),
        ),
      ],
    ),
  );
}
