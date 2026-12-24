import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/theme.dart';
import '../features/auth/auth_controller.dart';
import '../features/entities.dart';
import '../l10n/app_localizations.dart';

/// Left side menu: Home, the "Entities" group (one item per entity) and Profile.
class AppDrawer extends ConsumerWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final user = ref.watch(authProvider).value;
    final location = GoRouterState.of(context).matchedLocation;
    List<EntityMenuItem> visible(MenuGroup group) => [
          for (final e in entityMenu)
            if (e.group == group &&
              (user == null ? group == MenuGroup.entities : e.types.contains(user.type)))
            e,
        ];
    final entities = visible(MenuGroup.entities);
    final mine = visible(MenuGroup.mine);

    void go(String route) {
      Navigator.of(context).pop();
      context.go(route);
    }

    return Drawer(
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              color: AppColors.forest,
              image: DecorationImage(
                image: AssetImage('assets/header_bg.png'),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(Color(0xB814421E), BlendMode.srcOver),
              ),
            ),
            padding: EdgeInsets.fromLTRB(
                20, MediaQuery.of(context).padding.top + 28, 20, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: AppColors.lime,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    (user?.name.isNotEmpty ?? false) ? user!.name[0].toUpperCase() : '?',
                    style: const TextStyle(
                        color: AppColors.forest, fontSize: 28, fontWeight: FontWeight.w900),
                  ),
                ),
                const SizedBox(height: 14),
                Text(user?.name ?? '',
                    style: const TextStyle(
                        color: Colors.white, fontSize: 18, fontWeight: FontWeight.w800)),
                if (user != null)
                  Text(user.email,
                      style: TextStyle(color: Colors.white.withValues(alpha: 0.8))),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 8),
              children: [
                _Tile(
                  icon: Icons.home_outlined,
                  label: l.tabHome,
                  selected: location == '/',
                  onTap: () => go('/'),
                ),
                for (final g in [
                  (entities, Icons.category_outlined, l.entities),
                  (mine, Icons.folder_shared_outlined, l.myArea),
                ])
                  if (g.$1.isNotEmpty)
                    Theme(
                      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                      child: ExpansionTile(
                        initiallyExpanded: true,
                        leading: Icon(g.$2, color: AppColors.iconGreen),
                        title: Text(g.$3,
                            style: const TextStyle(
                                fontWeight: FontWeight.w700, color: AppColors.ink)),
                        iconColor: AppColors.ink,
                        collapsedIconColor: AppColors.ink,
                        tilePadding: const EdgeInsets.symmetric(horizontal: 20),
                        children: [
                          for (final e in g.$1)
                            _Tile(
                              icon: e.icon,
                              label: e.label(l),
                              indent: 20,
                              selected: location.startsWith(e.route),
                              onTap: () => go(e.route),
                            ),
                        ],
                      ),
                    ),
                _Tile(
                  icon: Icons.person_outline,
                  label: l.tabProfile,
                  selected: location == '/profile',
                  onTap: () => go('/profile'),
                ),
                _Tile(
                  icon: Icons.favorite_outline,
                  label: l.supportTitle,
                  onTap: () {
                    Navigator.of(context).pop();
                    context.push('/support');
                  },
                ),
                _Tile(
                  icon: Icons.info_outline,
                  label: l.aboutTitle,
                  selected: location == '/about',
                  onTap: () => go('/about'),
                ),
              ],
            ),
          ),
          const Divider(),
          SafeArea(
            top: false,
            child: _Tile(
              icon: user == null ? Icons.login : Icons.logout,
              label: user == null ? l.signIn : l.signOut,
              color: user == null ? null : AppColors.danger,
              onTap: () {
                Navigator.of(context).pop();
                if (user == null) {
                  context.go('/login');
                } else {
                  ref.read(authProvider.notifier).logout();
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({
    required this.icon,
    required this.label,
    required this.onTap,
    this.selected = false,
    this.indent = 0,
    this.color,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool selected;
  final double indent;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final fg = color ?? AppColors.ink;
    return Padding(
      padding: EdgeInsets.fromLTRB(12 + indent, 2, 12, 2),
      child: Material(
        color: selected ? AppColors.paleGreen : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            child: Row(children: [
              Icon(icon, color: color ?? AppColors.iconGreen),
              const SizedBox(width: 14),
              Expanded(
                child: Text(label,
                    style: TextStyle(
                        color: fg,
                        fontSize: 16,
                        fontWeight: selected ? FontWeight.w800 : FontWeight.w600)),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}
