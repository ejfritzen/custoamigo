import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/labels.dart';
import '../../core/theme.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets/catalog_widgets.dart';
import '../../widgets/common.dart';
import '../catalog_repository.dart';

class MyAnimalsScreen extends ConsumerStatefulWidget {
  const MyAnimalsScreen({super.key});

  @override
  ConsumerState<MyAnimalsScreen> createState() => _MyAnimalsScreenState();
}

class _MyAnimalsScreenState extends ConsumerState<MyAnimalsScreen> {
  final _scroll = ScrollController();

  @override
  void initState() {
    super.initState();
    _scroll.addListener(() {
      if (_scroll.position.pixels > _scroll.position.maxScrollExtent - 300) {
        ref.read(myAnimalsProvider.notifier).loadMore();
      }
    });
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final labels = Labels(l);
    final state = ref.watch(myAnimalsProvider);
    final controller = ref.read(myAnimalsProvider.notifier);
    final org = ref.watch(myOrganizationProvider).value;
    final status = state.filter.status;

    Widget chip(String label, String? value) => Padding(
          padding: const EdgeInsets.only(right: 8),
          child: ChoiceChip(
            label: Text(label,
                style: TextStyle(
                    color: status == value ? Colors.white : AppColors.ink,
                    fontWeight: FontWeight.w600)),
            selected: status == value,
            showCheckmark: false,
            onSelected: (_) => controller.setFilter((status: value)),
          ),
        );

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: Text(l.newAnimal),
        onPressed: () async {
          if (org == null) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(l.completeOrgProfile)));
            context.go('/my/organization');
            return;
          }
          await context.push('/my/animals/new');
        },
      ),
      body: Column(children: [
        ScreenHeader(title: l.navMyAnimals),
        const SizedBox(height: 14),
        SizedBox(
          height: 40,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            children: [
              chip(l.filterAll, null),
              chip(labels.animalStatus('pending'), 'pending'),
              chip(labels.animalStatus('available'), 'available'),
              chip(labels.animalStatus('in_process'), 'in_process'),
              chip(labels.animalStatus('adopted'), 'adopted'),
              chip(labels.animalStatus('archived'), 'archived'),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: Builder(builder: (context) {
            if (state.items.isEmpty && state.loading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state.items.isEmpty && state.error != null) {
              return EmptyState(
                  icon: Icons.cloud_off, message: l.genericError, onRetry: controller.refresh);
            }
            if (state.items.isEmpty) {
              return EmptyState(
                  icon: Icons.pets, message: org == null ? l.completeOrgProfile : l.noMyAnimals);
            }
            return RefreshIndicator(
              onRefresh: controller.refresh,
              child: GridView.builder(
                controller: _scroll,
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 96),
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 260,
                  mainAxisSpacing: 14,
                  crossAxisSpacing: 14,
                  childAspectRatio: 0.72,
                ),
                itemCount: state.items.length + (state.hasMore ? 1 : 0),
                itemBuilder: (context, i) {
                  if (i >= state.items.length) {
                    return const Center(child: CircularProgressIndicator(strokeWidth: 2.5));
                  }
                  final animal = state.items[i];
                  return AnimalCard(
                    animal,
                    showStatus: true,
                    onTap: () => context.push('/my/animals/${animal.id}/edit'),
                  );
                },
              ),
            );
          }),
        ),
      ]),
    );
  }
}
