import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/links.dart';
import '../../core/theme.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets/catalog_widgets.dart';
import '../../widgets/common.dart';
import '../animals/animal_detail_screen.dart' show SectionHeaderInline;
import '../catalog_repository.dart';
import 'organization.dart';

class OrganizationDetailScreen extends ConsumerWidget {
  const OrganizationDetailScreen(this.id, {super.key});
  final int id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final async = ref.watch(organizationDetailProvider(id));

    return Scaffold(
      appBar: AppBar(title: Text(l.organizationsTitle)),
      body: async.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => EmptyState(
          icon: Icons.cloud_off,
          message: l.genericError,
          onRetry: () => ref.invalidate(organizationDetailProvider(id)),
        ),
        data: (org) => _Body(org),
      ),
    );
  }
}

class _Body extends ConsumerWidget {
  const _Body(this.org);
  final Organization org;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Center(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: SizedBox(
              width: 112,
              height: 112,
              child: NetworkPhoto(org.logoUrl, icon: Icons.volunteer_activism_outlined),
            ),
          ),
        ),
        const SizedBox(height: 14),
        Text(org.name,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
        if (org.place.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(org.place,
                textAlign: TextAlign.center, style: TextStyle(color: Colors.grey.shade700)),
          ),
        if (org.verified)
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Center(child: InfoChip(Icons.verified, l.verified)),
          ),
        if (org.description != null && org.description!.isNotEmpty) ...[
          const SizedBox(height: 20),
          Text(org.description!, style: const TextStyle(fontSize: 16, height: 1.45)),
        ],
        if (org.pixKey != null && org.pixKey!.isNotEmpty) ...[
          SectionHeaderInline(l.pixKey),
          Card(
            child: ListTile(
              leading: const Icon(Icons.pix, color: AppColors.iconGreen),
              title: Text(org.pixKey!, style: const TextStyle(fontWeight: FontWeight.w700)),
              trailing: IconButton(
                tooltip: l.copyPix,
                icon: const Icon(Icons.copy),
                onPressed: () async {
                  final messenger = ScaffoldMessenger.of(context);
                  await Clipboard.setData(ClipboardData(text: org.pixKey!));
                  messenger.showSnackBar(SnackBar(content: Text(l.copied)));
                },
              ),
            ),
          ),
        ],
        if ((org.website ?? '').isNotEmpty || (org.instagram ?? '').isNotEmpty) ...[
          const SizedBox(height: 16),
          Card(
            child: Column(children: [
              if ((org.website ?? '').isNotEmpty)
                ListTile(
                  leading: const Icon(Icons.public, color: AppColors.iconGreen),
                  title: Text(l.website),
                  subtitle: Text(org.website!),
                  onTap: () => Links.web(context, org.website!),
                ),
              if ((org.website ?? '').isNotEmpty && (org.instagram ?? '').isNotEmpty)
                const Divider(height: 1),
              if ((org.instagram ?? '').isNotEmpty)
                ListTile(
                  leading: const Icon(Icons.camera_alt_outlined, color: AppColors.iconGreen),
                  title: Text(l.instagram),
                  subtitle: Text(org.instagram!),
                  onTap: () => Links.instagram(context, org.instagram!),
                ),
            ]),
          ),
        ],
        const SizedBox(height: 20),
        OutlinedButton.icon(
          icon: const Icon(Icons.pets),
          label: Text(l.animalsTitle),
          onPressed: () {
            ref.read(animalsProvider.notifier).setFilter((search: '', species: null));
            context.go('/animals');
          },
        ),
      ],
    );
  }
}
