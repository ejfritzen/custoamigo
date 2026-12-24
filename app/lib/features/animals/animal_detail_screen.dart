import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/labels.dart';
import '../../core/theme.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets/catalog_widgets.dart';
import '../../widgets/common.dart';
import '../catalog_repository.dart';
import 'animal.dart';

class AnimalDetailScreen extends ConsumerWidget {
  const AnimalDetailScreen(this.id, {super.key});
  final int id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final async = ref.watch(animalDetailProvider(id));

    return Scaffold(
      appBar: AppBar(title: Text(l.animalsTitle)),
      body: async.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => EmptyState(
          icon: Icons.cloud_off,
          message: l.genericError,
          onRetry: () => ref.invalidate(animalDetailProvider(id)),
        ),
        data: (animal) => _Body(animal),
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body(this.animal);
  final Animal animal;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final labels = Labels(l);
    final org = animal.organization;
    final yesNo = <(IconData, String, bool?)>[
      (Icons.child_care, l.goodWithKids, animal.goodWithKids),
      (Icons.pets, l.goodWithDogs, animal.goodWithDogs),
      (Icons.cruelty_free, l.goodWithCats, animal.goodWithCats),
    ].where((e) => e.$3 == true).toList();

    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              PhotoCarousel([for (final p in animal.photos) p.url]),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      Expanded(
                        child: Text(animal.name,
                            style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900)),
                      ),
                      StatusBadge(labels.animalStatus(animal.status),
                          color: moderationColor(animal.status)),
                    ]),
                    const SizedBox(height: 4),
                    Text(
                      [
                        labels.species(animal.species),
                        labels.sex(animal.sex),
                        labels.age(animal.ageMonths),
                      ].join(' · '),
                      style: TextStyle(color: Colors.grey.shade700, fontSize: 15),
                    ),
                    if (animal.place.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Row(children: [
                        const Icon(Icons.place_outlined, size: 18, color: AppColors.iconGreen),
                        const SizedBox(width: 4),
                        Text(animal.place),
                      ]),
                    ],
                    const SizedBox(height: 16),
                    Wrap(spacing: 8, runSpacing: 8, children: [
                      if (animal.size != null)
                        InfoChip(Icons.straighten, labels.size(animal.size)),
                      if (animal.breed != null) InfoChip(Icons.pets, animal.breed!),
                      if (animal.color != null) InfoChip(Icons.palette_outlined, animal.color!),
                    ]),
                    if (animal.description != null && animal.description!.isNotEmpty) ...[
                      const SizedBox(height: 20),
                      Text(animal.description!, style: const TextStyle(fontSize: 16, height: 1.45)),
                    ],
                    if (animal.temperament != null && animal.temperament!.isNotEmpty) ...[
                      const SizedBox(height: 20),
                      Text(l.temperament,
                          style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
                      const SizedBox(height: 4),
                      Text(animal.temperament!, style: const TextStyle(height: 1.4)),
                    ],
                    const SizedBox(height: 20),
                    Text(l.healthTitle,
                        style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
                    const SizedBox(height: 8),
                    Wrap(spacing: 8, runSpacing: 8, children: [
                      InfoChip(Icons.vaccines_outlined, l.vaccinated, on: animal.vaccinated),
                      InfoChip(Icons.healing_outlined, l.neutered, on: animal.neutered),
                      InfoChip(Icons.bug_report_outlined, l.dewormed, on: animal.dewormed),
                    ]),
                    if (animal.specialNeeds != null && animal.specialNeeds!.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      Text('${l.specialNeeds}: ${animal.specialNeeds}'),
                    ],
                    if (yesNo.isNotEmpty) ...[
                      const SizedBox(height: 20),
                      Text(l.getsAlongWith,
                          style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
                      const SizedBox(height: 8),
                      Wrap(spacing: 8, runSpacing: 8, children: [
                        for (final e in yesNo) InfoChip(e.$1, e.$2),
                      ]),
                    ],
                    if (org != null) ...[
                      SectionHeaderInline(l.rescuedBy),
                      Card(
                        child: NavRow(
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: SizedBox(
                              width: 56,
                              height: 56,
                              child: NetworkPhoto(org.logoUrl, icon: Icons.volunteer_activism_outlined),
                            ),
                          ),
                          title: org.name,
                          subtitle: org.place,
                          onTap: () => context.push('/organizations/${org.id}'),
                        ),
                      ),
                    ],
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ],
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
            child: FilledButton.icon(
              icon: const Icon(Icons.favorite),
              label: Text(l.adoptCta),
              onPressed: animal.status == 'available'
                  ? () => showDialog<void>(
                        context: context,
                        builder: (_) => AlertDialog(
                          title: Text(l.adoptSoonTitle),
                          content: Text(l.adoptSoonBody),
                          actions: [
                            TextButton(
                                onPressed: () => Navigator.pop(context), child: Text(l.ok)),
                          ],
                        ),
                      )
                  : null,
            ),
          ),
        ),
      ],
    );
  }
}

class SectionHeaderInline extends StatelessWidget {
  const SectionHeaderInline(this.title, {super.key});
  final String title;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: 24, bottom: 10),
        child: Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
      );
}
