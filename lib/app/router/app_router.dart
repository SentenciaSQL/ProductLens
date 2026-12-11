import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:product_lens/app/router/app_routes.dart';
import 'package:product_lens/features/explore/presentation/pages/explore_page.dart';
import 'package:product_lens/features/favorites/presentation/pages/favorites_page.dart';
import 'package:product_lens/features/home/presentation/pages/home_page.dart';
import 'package:product_lens/features/profile/presentation/pages/legal_page.dart';
import 'package:product_lens/features/profile/presentation/pages/profile_page.dart';
import 'package:product_lens/features/scanner/presentation/pages/scanner_entry_page.dart';
import 'package:product_lens/features/shell/presentation/pages/main_shell_page.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: AppRoutes.home,
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return MainShellPage(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.home,
                pageBuilder: (context, state) => const NoTransitionPage(
                  child: HomePage(),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.explore,
                pageBuilder: (context, state) => const NoTransitionPage(
                  child: ExplorePage(),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.favorites,
                pageBuilder: (context, state) => const NoTransitionPage(
                  child: FavoritesPage(),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.profile,
                pageBuilder: (context, state) => const NoTransitionPage(
                  child: ProfilePage(),
                ),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: AppRoutes.scan,
        builder: (context, state) => const ScannerEntryPage(),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: AppRoutes.privacy,
        builder: (context, state) => const LegalPage(kind: LegalKind.privacy),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: AppRoutes.terms,
        builder: (context, state) => const LegalPage(kind: LegalKind.terms),
      ),
    ],
  );
});
