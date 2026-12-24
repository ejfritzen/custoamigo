import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/theme.dart';
import '../l10n/app_localizations.dart';
import '../widgets/app_drawer.dart';

class AppShell extends ConsumerWidget {
  const AppShell({super.key, required this.shell});
  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    // Bar: home (branch 0), about (8) and profile (1). The lists are reached from the side menu.
    final items = <(int, IconData, String)>[
      (0, Icons.home_outlined, l.tabHome),
      (8, Icons.info_outline, l.aboutTitle),
      (1, Icons.person_outline, l.tabProfile),
    ];

    return Scaffold(
      drawer: const AppDrawer(),
      body: shell,
      bottomNavigationBar: Container(
        color: AppColors.navBg,
        child: SafeArea(
          top: false,
          child: Row(
            children: [
              for (final item in items)
                Expanded(
                  child: _NavItem(
                    icon: item.$2,
                    label: item.$3,
                    selected: item.$1 == shell.currentIndex,
                    onTap: () => shell.goBranch(item.$1,
                        initialLocation: item.$1 == shell.currentIndex),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.lime : Colors.white70;
    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 3,
            margin: const EdgeInsets.symmetric(horizontal: 12),
            color: selected ? AppColors.lime : Colors.transparent,
          ),
          const SizedBox(height: 10),
          Icon(icon, color: color, size: 26),
          const SizedBox(height: 4),
          Text(label,
              style: TextStyle(
                  color: color,
                  fontSize: 12,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500)),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}
