import 'dart:math';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/constants/types.dart';
import '../../../core/widgets/buttons/main_button.dart';
import '../../../di/hash_clash_di.dart';

@RoutePage()
class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileState = ref.watch(HashClashDi.profileProvider);
    final length = min(
      MediaQuery.of(context).size.width,
      MediaQuery.of(context).size.height,
    );
    return profileState.map(
      idle: (_) => const EmptyProfile(),
      user: (user) => Scaffold(
        body: SingleChildScrollView(
          child: SizedBox(
            width: double.infinity,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(height: length / 15),
                ClipRRect(
                  borderRadius: BorderRadius.circular(1000),
                  child: CircleAvatar(
                    radius: length / 3 / 2,
                    child: Padding(
                      padding: EdgeInsets.only(top: length / 15),
                      child: Icon(Icons.person_4, size: length / 3),
                    ),
                  ),
                ),
                ListTile(leading: Text('Имя'), title: Text(user.username)),
                ListTile(
                  leading: Text('E-mail'),
                  title: Text(user.email.toString()),
                  trailing: Text(
                    user.isEmailConfirmed ? 'Подтверждена' : 'Неподтверждена',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class EmptyProfile extends ConsumerWidget {
  const EmptyProfile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final length = min(
      MediaQuery.of(context).size.width,
      MediaQuery.of(context).size.height,
    );
    return RefreshIndicator.adaptive(
      displacement: 60.0,
      onRefresh: () async =>
          ref.watch(HashClashDi.profileProvider.notifier).tryFetchUser(),
      triggerMode: RefreshIndicatorTriggerMode.anywhere,
      child: LayoutBuilder(
        builder: (context, constraints) => SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(1000),
                    child: CircleAvatar(
                      radius: length / 3 / 2,
                      child: Padding(
                        padding: EdgeInsets.only(top: length / 15),
                        child: Icon(Icons.person_4, size: length / 3),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Не удалось загрузить данные пользователя',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 24,
                      height: 28.63 / 24,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 32),
                  MainButton(
                    height: 50,
                    width: double.infinity,
                    title: const Text(
                      'Обновить',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        color: Colors.white,
                      ),
                    ),
                    onPressed: () async => ref
                        .watch(HashClashDi.profileProvider.notifier)
                        .tryFetchUser(),
                    type: TopGType.statistics,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
