import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../l10n/app_localizations.dart';
import '../../widgets/catalog_widgets.dart';
import '../../widgets/common.dart';
import '../catalog_repository.dart';

class OrganizationsScreen extends ConsumerStatefulWidget {
  const OrganizationsScreen({super.key});

  @override
  ConsumerState<OrganizationsScreen> createState() => _OrganizationsScreenState();
}

class _OrganizationsScreenState extends ConsumerState<OrganizationsScreen> {
  final _scroll = ScrollController();
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _scroll.addListener(() {
      if (_scroll.position.pixels > _scroll.position.maxScrollExtent - 300) {
        ref.read(organizationsProvider.notifier).loadMore();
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
    final state = ref.watch(organizationsProvider);
    final controller = ref.read(organizationsProvider.notifier);

    return Column(
      children: [
        ScreenHeader(
          title: l.organizationsTitle,
          child: TextField(
            onChanged: (v) {
              _debounce?.cancel();
              _debounce = Timer(const Duration(milliseconds: 400),
                  () => controller.setFilter((search: v.trim())));
            },
            decoration: InputDecoration(
                hintText: l.searchOrganizations, prefixIcon: const Icon(Icons.search)),
          ),
        ),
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
                  icon: Icons.volunteer_activism_outlined, message: l.noOrganizations);
            }
            return RefreshIndicator(
              onRefresh: controller.refresh,
              child: ListView.separated(
                controller: _scroll,
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.only(top: 12, bottom: 24),
                itemCount: state.items.length + (state.hasMore ? 1 : 0),
                separatorBuilder: (_, _) => const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20), child: Divider()),
                itemBuilder: (context, i) {
                  if (i >= state.items.length) {
                    return const Padding(
                        padding: EdgeInsets.all(16),
                        child: Center(child: CircularProgressIndicator(strokeWidth: 2.5)));
                  }
                  final org = state.items[i];
                  return NavRow(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: SizedBox(
                        width: 56,
                        height: 56,
                        child: NetworkPhoto(org.logoUrl, icon: Icons.volunteer_activism_outlined),
                      ),
                    ),
                    title: org.name,
                    subtitle: org.place.isEmpty ? null : org.place,
                    trailing: org.verified
                        ? const Icon(Icons.verified, color: Colors.green, size: 20)
                        : null,
                    onTap: () => context.push('/organizations/${org.id}'),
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
