import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/labels.dart';
import '../../core/theme.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets/catalog_widgets.dart';
import '../../widgets/common.dart';
import '../catalog_repository.dart';

class AnimalsScreen extends ConsumerStatefulWidget {
  const AnimalsScreen({super.key});

  @override
  ConsumerState<AnimalsScreen> createState() => _AnimalsScreenState();
}

class _AnimalsScreenState extends ConsumerState<AnimalsScreen> {
  final _scroll = ScrollController();
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _scroll.addListener(() {
      if (_scroll.position.pixels > _scroll.position.maxScrollExtent - 300) {
        ref.read(animalsProvider.notifier).loadMore();
      }
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _scroll.dispose();
    super.dispose();
  }

  void _onSearch(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), () {
      final c = ref.read(animalsProvider.notifier);
      c.setFilter((search: value.trim(), species: ref.read(animalsProvider).filter.species));
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final labels = Labels(l);
    final state = ref.watch(animalsProvider);
    final controller = ref.read(animalsProvider.notifier);
    final f = state.filter;

    Widget chip(String label, String? species) => Padding(
          padding: const EdgeInsets.only(right: 8),
          child: ChoiceChip(
            label: Text(label,
                style: TextStyle(
                    color: f.species == species ? Colors.white : AppColors.ink,
                    fontWeight: FontWeight.w600)),
            selected: f.species == species,
            showCheckmark: false,
            onSelected: (_) => controller.setFilter((search: f.search, species: species)),
          ),
        );

    return Column(
      children: [
        ScreenHeader(
          title: l.animalsTitle,
          child: TextField(
            onChanged: _onSearch,
            decoration: InputDecoration(
              hintText: l.searchAnimals,
              prefixIcon: const Icon(Icons.search),
            ),
          ),
        ),
        const SizedBox(height: 14),
        SizedBox(
          height: 40,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            children: [
              chip(l.filterAll, null),
              chip(labels.speciesPlural('dog'), 'dog'),
              chip(labels.speciesPlural('cat'), 'cat'),
              chip(labels.speciesPlural('other'), 'other'),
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
              return EmptyState(icon: Icons.pets, message: l.noAnimals);
            }
            return RefreshIndicator(
              onRefresh: controller.refresh,
              child: GridView.builder(
                controller: _scroll,
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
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
                  return AnimalCard(animal, onTap: () => context.push('/animals/${animal.id}'));
                },
              ),
            );
          }),
        ),
      ],
    );
  }
}
