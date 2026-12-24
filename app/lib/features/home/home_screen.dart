import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets/brand.dart';
import '../../widgets/common.dart';
import '../auth/auth_controller.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final user = ref.watch(authProvider).value!;
    final typeLabel = switch (user.type) {
      'organization' => l.typeOrganization,
      'clinic' => l.typeClinic,
      _ => l.typeAdopter,
    };
    final place = [user.city, user.state].where((e) => e != null && e.isNotEmpty).join(' - ');
    final steps = [l.step1, l.step2, l.step3, l.step4, l.step5, l.step6, l.step7];

    return ListView(
      padding: EdgeInsets.zero,
      children: [
        ScreenHeader(
          title: l.hello(user.name.split(' ').first),
          child: GlassCard(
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
        SectionHeader(l.howItWorks),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  for (var i = 0; i < steps.length; i++)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 7),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 28,
                            height: 28,
                            alignment: Alignment.center,
                            decoration: const BoxDecoration(
                                color: AppColors.paleGreen, shape: BoxShape.circle),
                            child: Text('${i + 1}',
                                style: const TextStyle(
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.iconGreen)),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                              child: Padding(
                            padding: const EdgeInsets.only(top: 3),
                            child: Text(steps[i], style: const TextStyle(fontSize: 15)),
                          )),
                        ],
                      ),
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
        if (user.isOrganization) ...[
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
        if (user.isClinic) ...[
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
