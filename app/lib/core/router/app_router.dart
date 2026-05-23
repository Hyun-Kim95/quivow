import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:quivow_app/features/complete/complete_screen.dart';
import 'package:quivow_app/features/failure/failure_screen.dart';
import 'package:quivow_app/features/history/history_screen.dart';
import 'package:quivow_app/features/home/home_screen.dart';
import 'package:quivow_app/features/milestones/milestones_screen.dart';
import 'package:quivow_app/features/onboarding/onboarding_screen.dart';
import 'package:quivow_app/features/restart/restart_screen.dart';
import 'package:quivow_app/features/settings/settings_screen.dart';
import 'package:quivow_app/features/shell/quivow_tab_shell.dart';
import 'package:quivow_app/features/splash/splash_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        builder: (_, __) => const SplashScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (_, __) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/complete',
        builder: (_, __) => const CompleteScreen(),
      ),
      GoRoute(
        path: '/failure',
        builder: (_, __) => const FailureScreen(),
      ),
      GoRoute(
        path: '/restart',
        builder: (_, __) => const RestartScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (_, __, navigationShell) =>
            QuivowTabShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home',
                builder: (_, __) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/milestones',
                builder: (_, __) => const MilestonesScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/history',
                builder: (_, __) => const HistoryScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/settings',
                builder: (_, __) => const SettingsScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
    redirect: (context, state) => null,
  );
});
