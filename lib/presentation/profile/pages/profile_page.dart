import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/theme/constants/constants.dart';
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
                                Text(
                                  user.username,
                                  style: const TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                  ),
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
                                      onPressed: () {},
                                      child: const Text('Подтвердить почту'),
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
                                    Text(
                                      user.username,
                                      style: const TextStyle(
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Row(
                                      children: [
                                        if (user.email == null)
                                          ElevatedButton(
                                            onPressed: () {},
                                            child: const Text('Указать почту'),
                                          ),
                                        Text(
                                          user.email ?? 'sex',
                                          style: const TextStyle(
                                            fontSize: 16,
                                            color: Colors.grey,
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

  Future<void> _showEmailDialog(BuildContext context, WidgetRef ref) async {}
}
