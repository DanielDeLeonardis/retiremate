import 'package:go_router/go_router.dart';

import '../../features/dashboard/presentation/dashboard_screen.dart';
import '../../features/glossary/presentation/glossary_screen.dart';
import '../../features/money/presentation/money_hub_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';
import '../../features/time/presentation/time_placeholder_screen.dart';
import 'adaptive_shell.dart';

/// Top-level route paths for RetireMate.
abstract final class AppRoutes {
  static const String dashboard = '/dashboard';
  static const String time = '/time';
  static const String money = '/money';
  static const String glossary = '/glossary';
  static const String settings = '/settings';
}

/// Creates the application [GoRouter] configured with a stateful adaptive shell.
GoRouter createAppRouter({String initialLocation = AppRoutes.dashboard}) {
  return GoRouter(
    initialLocation: initialLocation,
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return AdaptiveShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.dashboard,
                builder: (context, state) => const DashboardScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.time,
                builder: (context, state) => const TimePlaceholderScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.money,
                builder: (context, state) => const MoneyHubScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.glossary,
                builder: (context, state) => const GlossaryScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.settings,
                builder: (context, state) => const SettingsScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
