import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../l10n/app_localizations.dart';
import '../../widgets/catalog_widgets.dart';
import '../../widgets/common.dart';
import '../animals/animal.dart';
import '../catalog_repository.dart';

/// Newest animals waiting for a home (same request as the first page of the list).
final latestAnimalsProvider = FutureProvider.autoDispose<List<Animal>>((ref) async {
  final page = await ref.watch(catalogRepositoryProvider).animals(1, (search: '', species: null));
  return page.items.take(6).toList();
});

/// Photos of the animals on the home screen. Stays hidden when there is nothing to show.
class AdoptionGallery extends ConsumerWidget {
  const AdoptionGallery({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final animals = ref.watch(latestAnimalsProvider).value ?? const <Animal>[];
    if (animals.isEmpty) return const SizedBox.shrink();

    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      SectionHeader(l.animalsTitle, action: l.seeAll, onAction: () => context.go('/animals')),
      GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 220, childAspectRatio: 0.72, crossAxisSpacing: 8, mainAxisSpacing: 8),
        itemCount: animals.length,
        itemBuilder: (context, i) => AnimalCard(animals[i],
            onTap: () => context.push('/animals/${animals[i].id}')),
      ),
    ]);
  }
}
