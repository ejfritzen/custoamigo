import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../l10n/app_localizations.dart';
import '../auth/auth_controller.dart';
import '../../widgets/common.dart';
import '../../widgets/guest_card.dart';
import 'language_selector.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final user = ref.watch(authProvider).value;
    if (user == null) {
      return ListView(padding: EdgeInsets.zero, children: [
        ScreenHeader(title: l.tabProfile),
        const Padding(padding: EdgeInsets.all(20), child: GuestCard()),
        ListTile(
          leading: const Icon(Icons.language),
          title: Text(l.language),
          trailing: const LanguageButton(),
        ),
        ListTile(
          leading: const Icon(Icons.dns_outlined),
          title: Text(l.serverAddress),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => context.push('/server'),
        ),
      ]);
    }

    return ListView(
      padding: EdgeInsets.zero,
      children: [
        ScreenHeader(
          title: l.tabProfile,
          child: GlassCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(user.name,
                    style: const TextStyle(
                        color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
                ...[
                  const SizedBox(height: 8),
                  Row(children: [
                    const Icon(Icons.mail_outline, color: Colors.white70, size: 20),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(user.email,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(color: Colors.white, fontSize: 15)),
                    ),
                  ]),
                ],
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(20),
          child: Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.edit_outlined),
                  title: Text(l.editProfile),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push('/profile/edit'),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.dns_outlined),
                  title: Text(l.serverAddress),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push('/server'),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.language),
                  title: Text(l.language),
                  trailing: const LanguageButton(),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.logout, color: Theme.of(context).colorScheme.error),
                  title: Text(l.signOut,
                      style: TextStyle(
                          color: Theme.of(context).colorScheme.error,
                          fontWeight: FontWeight.w700)),
                  onTap: () => ref.read(authProvider.notifier).logout(),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
