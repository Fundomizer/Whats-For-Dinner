import 'package:go_router/go_router.dart';
import 'package:whatsfordinner/layout/adaptive_layout.dart';
import 'package:whatsfordinner/screens/dish_details_screen.dart';
import 'package:whatsfordinner/screens/explore_screen.dart';
import 'package:whatsfordinner/screens/home_screen.dart';
import 'package:whatsfordinner/screens/roulette_screen.dart';
import 'package:whatsfordinner/screens/settings_screen.dart';

/// Collection of constant strings containing route names
enum Routes {
  // NOTE: Use this for top level navigation paths only
  homeScreen(path: '/'),
  exploreScreen(path: '/explore_screen'),
  rouletteScreen(path: '/roulette_screen'),
  settingsScreen(path: '/settings_screen'),

  // None top level navigation paths
  dishDetailsScreen(path: '/dish_details_screen', params: '/:dishId');

  final String path;
  final String? params;

  const Routes({this.path = "/", this.params});

  /// Retrieves a `Route` object from a string value
  static Routes? fromString(String? value) {
    if (value == null) return null;

    for (final route in Routes.values) {
      if (route.path.toLowerCase() == value.toLowerCase()) {
        return route;
      }
    }
    return null;
  }
}

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: Routes.homeScreen.path,
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return AdaptiveLayout(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.homeScreen.path,
                builder: (context, state) {
                  return HomeScreen();
                },
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.exploreScreen.path,
                builder: (context, state) {
                  return ExploreScreen();
                },
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.rouletteScreen.path,
                builder: (context, state) {
                  return RouletteScreen();
                },
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.settingsScreen.path,
                builder: (context, state) {
                  return SettingsScreen();
                },
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.dishDetailsScreen.path,
                builder: (context, state) {
                  final int id = int.parse(state.pathParameters["dishId"]!);
                  return DishDetailsScreen(dishId: id);
                },
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
