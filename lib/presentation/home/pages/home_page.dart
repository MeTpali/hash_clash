import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/widgets/types/encryption_type.dart';
import '../../../di/hash_clash_di.dart';
import '../../../routing/app_router.dart';

@RoutePage()
class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  EncryptionType? _selectedEncryption;
  bool? _isActive =
      true; // true = active only; false = deleted only; null = all

  @override
  Widget build(BuildContext context) {
    final textsState = ref.watch(HashClashDi.textsProvider);
    final profile = ref.watch(HashClashDi.profileProvider);

    return Scaffold(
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
      floatingActionButton: profile.maybeWhen(
        orElse: () => null,
        user:
            (
              id,
              username,
              type,
              isEmailConfirmed,
              isTotpConfirmed,
              email,
              createdAt,
            ) => FloatingActionButton(
              onPressed: () async {
                ref.read(HashClashDi.textProvider.notifier).startAdding(id);
                final result = await context.router.push(const TextRoute());
                if (result == true) {
                  await _applyFilters();
                }
              },
              child: const Icon(Icons.add),
            ),
      ),
      body: RefreshIndicator.adaptive(
        onRefresh: () async => _applyFilters(),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<EncryptionType?>(
                      value: _selectedEncryption,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        labelText: 'Шифрование',
                      ),
                      items: [
                        const DropdownMenuItem<EncryptionType?>(
                          value: null,
                          child: Text('Все'),
                        ),
                        ...EncryptionType.values.map(
                          (e) => DropdownMenuItem<EncryptionType?>(
                            value: e,
                            child: Text(e.name),
                          ),
                        ),
                      ],
                      onChanged: (val) async {
                        setState(() => _selectedEncryption = val);
                        await _applyFilters();
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  DropdownButton<bool?>(
                    value: _isActive,
                    items: const [
                      DropdownMenuItem<bool?>(
                        value: true,
                        child: Text('Активные'),
                      ),
                      DropdownMenuItem<bool?>(
                        value: false,
                        child: Text('Удалённые'),
                      ),
                      DropdownMenuItem<bool?>(value: null, child: Text('Все')),
                    ],
                    onChanged: (val) async {
                      setState(() => _isActive = val);
                      await _applyFilters();
                    },
                  ),
                ],
              ),
            ),
            Expanded(
              child: Builder(
                builder: (context) {
                  if (textsState.texts.isEmpty) {
                    return ListView(
                      children: const [
                        SizedBox(height: 80),
                        Center(child: Text('Нет текстов')),
                      ],
                    );
                  }
                  return ListView.separated(
                    padding: const EdgeInsets.all(12),
                    itemBuilder: (context, index) {
                      final t = textsState.texts[index];
                      return Card(
                        clipBehavior: Clip.hardEdge,
                        child: ListTile(
                          title: Text(
                            t.text.isEmpty ? '(пусто)' : t.text,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          subtitle: Text(
                            '${t.encryptionType.name} • ${t.isActive ? 'Активен' : 'Удалён'}',
                          ),
                          onTap: () async {
                            final userId = profile.maybeWhen(
                              orElse: () => null,
                              user:
                                  (
                                    id,
                                    username,
                                    type,
                                    isEmailConfirmed,
                                    isTotpConfirmed,
                                    email,
                                    createdAt,
                                  ) => id,
                            );
                            if (userId == null) return;
                            await ref
                                .read(HashClashDi.textProvider.notifier)
                                .fetchText(id: t.id, userId: userId);
                            if (!context.mounted) return;
                            final result = await context.router.push(
                              const TextRoute(),
                            );
                            if (result == true) {
                              await _applyFilters();
                            }
                          },
                        ),
                      );
                    },
                    separatorBuilder: (_, __) => const Divider(height: 1),
                    itemCount: textsState.texts.length,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _applyFilters() async {
    final profile = ref.read(HashClashDi.profileProvider);
    await profile.mapOrNull(
      user: (u) async {
        await ref
            .read(HashClashDi.textsProvider.notifier)
            .fetchTexts(
              userId: u.id,
              encryptionType: _selectedEncryption,
              isActive: _isActive,
            );
      },
    );
  }
}
