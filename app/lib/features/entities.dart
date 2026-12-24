import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';

enum MenuGroup { entities, mine }

/// One entry of the side menu. To add a new entity: append it to [entityMenu] and register
/// its route (a shell branch for lists) in app.dart.
class EntityMenuItem {
  const EntityMenuItem({
    required this.icon,
    required this.route,
    required this.types,
    required this.label,
    this.group = MenuGroup.entities,
  });

  final IconData icon;
  final String route;

  /// User types (adopter, organization, clinic) that see this item.
  final Set<String> types;
  final String Function(AppLocalizations) label;
  final MenuGroup group;
}

const _all = {'adopter', 'organization', 'clinic'};

final entityMenu = <EntityMenuItem>[
  EntityMenuItem(
    icon: Icons.pets,
    route: '/animals',
    types: _all,
    label: (l) => l.navAnimals,
  ),
  EntityMenuItem(
    icon: Icons.volunteer_activism_outlined,
    route: '/organizations',
    types: _all,
    label: (l) => l.navOrganizations,
  ),
  EntityMenuItem(
    icon: Icons.local_hospital_outlined,
    route: '/clinics',
    types: _all,
    label: (l) => l.navClinics,
  ),
  EntityMenuItem(
    icon: Icons.badge_outlined,
    route: '/my/organization',
    types: {'organization'},
    label: (l) => l.navMyOrganization,
    group: MenuGroup.mine,
  ),
  EntityMenuItem(
    icon: Icons.folder_special_outlined,
    route: '/my/animals',
    types: {'organization'},
    label: (l) => l.navMyAnimals,
    group: MenuGroup.mine,
  ),
  EntityMenuItem(
    icon: Icons.medical_services_outlined,
    route: '/my/clinic',
    types: {'clinic'},
    label: (l) => l.navMyClinic,
    group: MenuGroup.mine,
  ),
];
