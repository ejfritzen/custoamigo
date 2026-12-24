import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets/catalog_widgets.dart';
import '../../widgets/common.dart';
import '../catalog_repository.dart';

class ClinicsScreen extends ConsumerStatefulWidget {
  const ClinicsScreen({super.key});

  @override
  ConsumerState<ClinicsScreen> createState() => _ClinicsScreenState();
}

class _ClinicsScreenState extends ConsumerState<ClinicsScreen> {
  final _scroll = ScrollController();
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _scroll.addListener(() {
      if (_scroll.position.pixels > _scroll.position.maxScrollExtent - 300) {
        ref.read(clinicsProvider.notifier).loadMore();
      }
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final state = ref.watch(clinicsProvider);
    final controller = ref.read(clinicsProvider.notifier);
    final f = state.filter;

    Widget chip(String label, bool selected, VoidCallback onTap) => Padding(
          padding: const EdgeInsets.only(right: 8),
          child: ChoiceChip(
            label: Text(label,
                style: TextStyle(
                    color: selected ? Colors.white : AppColors.ink,
                    fontWeight: FontWeight.w600)),
            selected: selected,
            showCheckmark: false,
            onSelected: (_) => onTap(),
          ),
        );

    return Column(
      children: [
        ScreenHeader(
          title: l.clinicsTitle,
          child: TextField(
            onChanged: (v) {
              _debounce?.cancel();
              _debounce = Timer(
                  const Duration(milliseconds: 400),
                  () => controller
                      .setFilter((search: v.trim(), emergency: f.emergency, social: f.social)));
            },
            decoration:
                InputDecoration(hintText: l.searchClinics, prefixIcon: const Icon(Icons.search)),
          ),
        ),
        const SizedBox(height: 14),
        SizedBox(
          height: 40,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            children: [
              chip(l.emergency24h, f.emergency,
                  () => controller.setFilter((search: f.search, emergency: !f.emergency, social: f.social))),
              chip(l.socialPrice, f.social,
                  () => controller.setFilter((search: f.search, emergency: f.emergency, social: !f.social))),
            ],
          ),
        ),
        const SizedBox(height: 4),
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
              return EmptyState(icon: Icons.local_hospital_outlined, message: l.noClinics);
            }
            return RefreshIndicator(
              onRefresh: controller.refresh,
              child: ListView.separated(
                controller: _scroll,
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.only(top: 8, bottom: 24),
                itemCount: state.items.length + (state.hasMore ? 1 : 0),
                separatorBuilder: (_, _) => const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20), child: Divider()),
                itemBuilder: (context, i) {
                  if (i >= state.items.length) {
                    return const Padding(
                        padding: EdgeInsets.all(16),
                        child: Center(child: CircularProgressIndicator(strokeWidth: 2.5)));
                  }
                  final clinic = state.items[i];
                  return NavRow(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: SizedBox(
                        width: 56,
                        height: 56,
                        child: NetworkPhoto(clinic.logoUrl, icon: Icons.local_hospital_outlined),
                      ),
                    ),
                    title: clinic.name,
                    subtitle: [
                      clinic.place,
                      if (clinic.emergency24h) l.emergency24h,
                      if (clinic.socialPrice) l.socialPrice,
                    ].where((e) => e.isNotEmpty).join(' · '),
                    onTap: () => context.push('/clinics/${clinic.id}'),
                  );
                },
              ),
            );
          }),
        ),
      ],
    );
  }
}
