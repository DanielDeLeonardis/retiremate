import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/dashboard/presentation/dashboard_screen.dart';
import '../../features/electricity/presentation/electricity_screen.dart';
import '../../features/glossary/presentation/glossary_screen.dart';
import '../../features/income_expense/presentation/income_expense_screen.dart';
import '../../features/money/presentation/money_hub_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';
import '../../features/superannuation/presentation/superannuation_screen.dart';
import '../../features/time/presentation/time_screen.dart';
import 'adaptive_shell.dart';

/// Top-level route paths for RetireMate.
abstract final class AppRoutes {
  static const String dashboard = '/dashboard';
  static const String time = '/time';
  static const String money = '/money';
  static const String incomeExpense = '/money/income-expense';
  static const String electricity = '/money/electricity';
  static const String superannuation = '/money/superannuation';
  static const String glossary = '/glossary';
  static const String settings = '/settings';
}

/// Creates the application [GoRouter] configured with a stateful adaptive shell
/// that isolates semantics on inactive branches to prevent Windows `ui::AXTree`
/// orphan-node errors when switching tabs.
GoRouter createAppRouter({String initialLocation = AppRoutes.dashboard}) {
  return GoRouter(
    initialLocation: initialLocation,
    routes: [
      StatefulShellRoute(
        navigatorContainerBuilder: (context, navigationShell, children) {
          return _SemanticsSafeBranchContainer(
            currentIndex: navigationShell.currentIndex,
            children: children,
          );
        },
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
                builder: (context, state) => const TimeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.money,
                builder: (context, state) => const MoneyHubScreen(),
                routes: [
                  GoRoute(
                    path: 'income-expense',
                    builder: (context, state) => const IncomeExpenseScreen(),
                  ),
                  GoRoute(
                    path: 'electricity',
                    builder: (context, state) => const ElectricityScreen(),
                  ),
                  GoRoute(
                    path: 'superannuation',
                    builder: (context, state) => const SuperannuationScreen(),
                  ),
                ],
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

/// Preserves branch widget state like [IndexedStack] while excluding inactive
/// offstage branches from both tickers and the Semantics/AXTree bridge.
class _SemanticsSafeBranchContainer extends StatelessWidget {
  const _SemanticsSafeBranchContainer({
    required this.currentIndex,
    required this.children,
  });

  final int currentIndex;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        for (var i = 0; i < children.length; i++)
          Offstage(
            offstage: i != currentIndex,
            child: TickerMode(
              enabled: i == currentIndex,
              child: ExcludeSemantics(
                excluding: i != currentIndex,
                child: children[i],
              ),
            ),
          ),
      ],
    );
  }
}
