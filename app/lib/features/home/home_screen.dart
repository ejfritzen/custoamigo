import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../l10n/app_localizations.dart';
import '../../widgets/brand.dart';
import '../../widgets/common.dart';
import '../../widgets/guest_card.dart';
import '../auth/auth_controller.dart';
import 'adoption_gallery.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final user = ref.watch(authProvider).value; // null = browsing without account
    final typeLabel = switch (user?.type) {
      'organization' => l.typeOrganization,
      'clinic' => l.typeClinic,
      _ => l.typeAdopter,
    };
    final place = [user?.city, user?.state].where((e) => e != null && e.isNotEmpty).join(' - ');

    return ListView(
      padding: EdgeInsets.zero,
      children: [
        ScreenHeader(
          title: user == null ? 'Custo Amigo' : l.hello(user.name.split(' ').first),
          child: user == null ? null : GlassCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(typeLabel,
                    style: const TextStyle(
                        color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
                if (place.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Row(children: [
                    const Icon(Icons.place_outlined, color: Colors.white70, size: 20),
                    const SizedBox(width: 10),
                    Text(place, style: const TextStyle(color: Colors.white, fontSize: 15)),
                  ]),
                ],
              ],
            ),
          ),
        ),
        if (user == null)
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 20, 20, 0),
            child: GuestCard(),
          ),
        const AdoptionGallery(),
        SectionHeader(l.cacauTitle),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CacauAvatar(size: 72),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(l.cacauStory,
                        style: const TextStyle(fontSize: 15, height: 1.4)),
                  ),
                ],
              ),
            ),
          ),
        ),
        SectionHeader(l.entities),
        NavRow(
          leading: const IconSquare(Icons.pets),
          title: l.navAnimals,
          subtitle: l.animalsTitle,
          onTap: () => context.go('/animals'),
        ),
        NavRow(
          leading: const IconSquare(Icons.volunteer_activism_outlined),
          title: l.navOrganizations,
          onTap: () => context.go('/organizations'),
        ),
        NavRow(
          leading: const IconSquare(Icons.local_hospital_outlined),
          title: l.navClinics,
          onTap: () => context.go('/clinics'),
        ),
        if (user?.isOrganization ?? false) ...[
          SectionHeader(l.myArea),
          NavRow(
            leading: const IconSquare(Icons.folder_special_outlined),
            title: l.navMyAnimals,
            onTap: () => context.go('/my/animals'),
          ),
          NavRow(
            leading: const IconSquare(Icons.badge_outlined),
            title: l.navMyOrganization,
            onTap: () => context.go('/my/organization'),
          ),
        ],
        if (user?.isClinic ?? false) ...[
          SectionHeader(l.myArea),
          NavRow(
            leading: const IconSquare(Icons.medical_services_outlined),
            title: l.navMyClinic,
            onTap: () => context.go('/my/clinic'),
          ),
        ],
        const SizedBox(height: 32),
      ],
    );
  }
}
