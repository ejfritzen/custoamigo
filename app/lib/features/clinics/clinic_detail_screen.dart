import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/links.dart';
import '../../core/theme.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets/catalog_widgets.dart';
import '../../widgets/common.dart';
import '../animals/animal_detail_screen.dart' show SectionHeaderInline;
import '../catalog_repository.dart';
import 'clinic.dart';

class ClinicDetailScreen extends ConsumerWidget {
  const ClinicDetailScreen(this.id, {super.key});
  final int id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final async = ref.watch(clinicDetailProvider(id));

    return Scaffold(
      appBar: AppBar(title: Text(l.clinicsTitle)),
      body: async.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => EmptyState(
          icon: Icons.cloud_off,
          message: l.genericError,
          onRetry: () => ref.invalidate(clinicDetailProvider(id)),
        ),
        data: (clinic) => _Body(clinic),
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body(this.clinic);
  final Clinic clinic;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final phone = clinic.phone ?? '';
    final whats = clinic.whatsapp ?? '';

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Center(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: SizedBox(
              width: 112,
              height: 112,
              child: NetworkPhoto(clinic.logoUrl, icon: Icons.local_hospital_outlined),
            ),
          ),
        ),
        const SizedBox(height: 14),
        Text(clinic.name,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
        if (clinic.place.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(clinic.place,
                textAlign: TextAlign.center, style: TextStyle(color: Colors.grey.shade700)),
          ),
        const SizedBox(height: 12),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 8,
          runSpacing: 8,
          children: [
            if (clinic.emergency24h) InfoChip(Icons.emergency_outlined, l.emergency24h),
            if (clinic.socialPrice) InfoChip(Icons.volunteer_activism_outlined, l.socialPrice),
          ],
        ),
        const SizedBox(height: 18),
        Row(children: [
          if (phone.isNotEmpty)
            Expanded(
              child: FilledButton.icon(
                icon: const Icon(Icons.call),
                label: Text(l.call),
                onPressed: () => Links.call(context, phone),
              ),
            ),
          if (phone.isNotEmpty && whats.isNotEmpty) const SizedBox(width: 12),
          if (whats.isNotEmpty)
            Expanded(
              child: FilledButton.icon(
                icon: const Icon(Icons.chat),
                label: Text(l.openWhatsapp),
                onPressed: () => Links.whatsapp(context, whats),
              ),
            ),
        ]),
        if (clinic.description != null && clinic.description!.isNotEmpty) ...[
          const SizedBox(height: 20),
          Text(clinic.description!, style: const TextStyle(fontSize: 16, height: 1.45)),
        ],
        if ((clinic.address ?? '').isNotEmpty) ...[
          SectionHeaderInline(l.address),
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Icon(Icons.place_outlined, color: AppColors.iconGreen),
            const SizedBox(width: 8),
            Expanded(child: Text([clinic.address, clinic.place].where((e) => e != null && e.isNotEmpty).join(', '))),
          ]),
        ],
        if ((clinic.openingHours ?? '').isNotEmpty) ...[
          SectionHeaderInline(l.openingHours),
          Text(clinic.openingHours!, style: const TextStyle(height: 1.4)),
        ],
        if ((clinic.services ?? '').isNotEmpty) ...[
          SectionHeaderInline(l.services),
          Text(clinic.services!, style: const TextStyle(height: 1.4)),
        ],
        if ((clinic.website ?? '').isNotEmpty || (clinic.instagram ?? '').isNotEmpty) ...[
          const SizedBox(height: 16),
          Card(
            child: Column(children: [
              if ((clinic.website ?? '').isNotEmpty)
                ListTile(
                  leading: const Icon(Icons.public, color: AppColors.iconGreen),
                  title: Text(l.website),
                  subtitle: Text(clinic.website!),
                  onTap: () => Links.web(context, clinic.website!),
                ),
              if ((clinic.website ?? '').isNotEmpty && (clinic.instagram ?? '').isNotEmpty)
                const Divider(height: 1),
              if ((clinic.instagram ?? '').isNotEmpty)
                ListTile(
                  leading: const Icon(Icons.camera_alt_outlined, color: AppColors.iconGreen),
                  title: Text(l.instagram),
                  subtitle: Text(clinic.instagram!),
                  onTap: () => Links.instagram(context, clinic.instagram!),
                ),
            ]),
          ),
        ],
      ],
    );
  }
}
