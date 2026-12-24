import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'core/locale_controller.dart';
import 'core/theme.dart';
import 'features/about/about_screen.dart';
import 'features/auth/auth_controller.dart';
import 'features/auth/forgot_password_screen.dart';
import 'features/auth/login_screen.dart';
import 'features/auth/register_screen.dart';
import 'features/animals/animal_detail_screen.dart';
import 'features/animals/animals_screen.dart';
import 'features/clinics/clinic_detail_screen.dart';
import 'features/clinics/clinics_screen.dart';
import 'features/home/home_screen.dart';
import 'features/my/animal_form_screen.dart';
import 'features/my/my_animals_screen.dart';
import 'features/my/my_clinic_screen.dart';
import 'features/my/my_organization_screen.dart';
import 'features/organizations/organization_detail_screen.dart';
import 'features/organizations/organizations_screen.dart';
import 'features/profile/edit_profile_screen.dart';
import 'features/profile/profile_screen.dart';
import 'features/settings/server_settings_screen.dart';
import 'features/shell.dart';
import 'features/support/support_screen.dart';
import 'l10n/app_localizations.dart';
import 'widgets/offline_banner.dart';

/// Lets go_router re-run its redirect whenever the auth state changes.
class _AuthRefresh extends ChangeNotifier {
  _AuthRefresh(Ref ref) {
    ref.listen(authProvider, (_, _) => notifyListeners());
  }
}

final routerProvider = Provider<GoRouter>((ref) {
  final refresh = _AuthRefresh(ref);
  ref.onDispose(refresh.dispose);

  return GoRouter(
    navigatorKey: _rootKey,
    initialLocation: '/',
    refreshListenable: refresh,
    redirect: (context, state) {
      final auth = ref.read(authProvider);
      if (auth.isLoading) return null;
      final signedIn = auth.value != null;
      const publicRoutes = {'/login', '/register', '/forgot', '/server'};
      final atPublic = publicRoutes.contains(state.matchedLocation);
      // without an account: the public catalogue can be browsed; the rest asks to sign in
      final path = state.matchedLocation;
      final browsing = const {'/', '/profile', '/about', '/support'}.contains(path) ||
          path.startsWith('/animals') ||
          path.startsWith('/organizations') ||
          path.startsWith('/clinics');
      if (!signedIn) return atPublic || browsing ? null : '/login';
      if (atPublic && state.matchedLocation != '/server') return '/';
      return null;
    },
    routes: [
      GoRoute(path: '/login', builder: (_, _) => const LoginScreen()),
      GoRoute(path: '/register', builder: (_, _) => const RegisterScreen()),
      GoRoute(path: '/forgot', builder: (_, _) => const ForgotPasswordScreen()),
      GoRoute(path: '/server', builder: (_, _) => const ServerSettingsScreen()),
      StatefulShellRoute.indexedStack(
        builder: (_, _, shell) => AppShell(shell: shell),
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(path: '/', builder: (_, _) => const HomeScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: '/profile', builder: (_, _) => const ProfileScreen()),
          ]),
          // Lists reached from the side menu (the bottom bar only shows branches 0 and 1).
          StatefulShellBranch(routes: [
            GoRoute(path: '/animals', builder: (_, _) => const AnimalsScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: '/organizations', builder: (_, _) => const OrganizationsScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: '/clinics', builder: (_, _) => const ClinicsScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: '/my/organization', builder: (_, _) => const MyOrganizationScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: '/my/animals', builder: (_, _) => const MyAnimalsScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: '/my/clinic', builder: (_, _) => const MyClinicScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: '/about', builder: (_, _) => const AboutScreen()),
          ]),
        ],
      ),
      // Full-screen routes above the tab bar.
      GoRoute(
        path: '/animals/:id',
        parentNavigatorKey: _rootKey,
        builder: (_, state) => AnimalDetailScreen(int.parse(state.pathParameters['id']!)),
      ),
      GoRoute(
        path: '/organizations/:id',
        parentNavigatorKey: _rootKey,
        builder: (_, state) => OrganizationDetailScreen(int.parse(state.pathParameters['id']!)),
      ),
      GoRoute(
        path: '/clinics/:id',
        parentNavigatorKey: _rootKey,
        builder: (_, state) => ClinicDetailScreen(int.parse(state.pathParameters['id']!)),
      ),
      GoRoute(
        path: '/my/animals/new',
        parentNavigatorKey: _rootKey,
        builder: (_, _) => const AnimalFormScreen(),
      ),
      GoRoute(
        path: '/my/animals/:id/edit',
        parentNavigatorKey: _rootKey,
        builder: (_, state) => AnimalFormScreen(id: int.parse(state.pathParameters['id']!)),
      ),
      GoRoute(
        path: '/support',
        parentNavigatorKey: _rootKey,
        builder: (_, _) => const SupportScreen(),
      ),
      GoRoute(
        path: '/profile/edit',
        parentNavigatorKey: _rootKey,
        builder: (_, _) => const EditProfileScreen(),
      ),
    ],
  );
});

final _rootKey = GlobalKey<NavigatorState>();

class PersonalApp extends ConsumerWidget {
  const PersonalApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authProvider);
    if (auth.isLoading) {
      // no navigator here: in the browser it would rewrite the address to "/" and lose the link
      return MaterialApp(
        theme: buildTheme(),
        debugShowCheckedModeBanner: false,
        builder: (_, _) => const Scaffold(body: Center(child: CircularProgressIndicator())),
      );
    }

    return MaterialApp.router(
      title: 'Custo Amigo',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      locale: ref.watch(localeProvider),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      routerConfig: ref.watch(routerProvider),
      builder: (_, child) => OfflineBanner(child: child!),
    );
  }
}
