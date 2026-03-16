import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:world_clock/features/clock/presentation/screens/clock_screen.dart';
import 'package:world_clock/features/comparison/presentation/screens/comparison_screen.dart';
import 'package:world_clock/features/converter/presentation/screens/converter_screen.dart';
import 'package:world_clock/features/favorites/presentation/screens/favorites_screen.dart';
import 'package:world_clock/features/meeting_planner/presentation/screens/meeting_planner_screen.dart';
import 'package:world_clock/features/search/presentation/screens/search_screen.dart';
import 'package:world_clock/features/settings/presentation/screens/settings_screen.dart';
import 'package:world_clock/shell.dart';

final appRouter = GoRouter(
  initialLocation: '/clocks',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          AppShell(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/clocks',
              builder: (context, state) => const ClockScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/favorites',
              builder: (context, state) => const FavoritesScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/compare',
              builder: (context, state) => const ComparisonScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/planner',
              builder: (context, state) => const MeetingPlannerScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/converter',
              builder: (context, state) => const ConverterScreen(),
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: '/search',
      pageBuilder: (context, state) => const MaterialPage<void>(
        fullscreenDialog: true,
        child: SearchScreen(),
      ),
    ),
    GoRoute(
      path: '/settings',
      builder: (context, state) => const SettingsScreen(),
    ),
  ],
);
