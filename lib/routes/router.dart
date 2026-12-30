import 'package:go_router/go_router.dart';
import 'package:whatsfordinner/enums/recipe_form_mode.dart';
import 'package:whatsfordinner/enums/recipe_source.dart';
import 'package:whatsfordinner/layout/adaptive_layout.dart';
import 'package:whatsfordinner/screens/main/cookbook_screen.dart';
import 'package:whatsfordinner/screens/main/explore_screen.dart';
import 'package:whatsfordinner/screens/main/roulette_screen.dart';
import 'package:whatsfordinner/screens/main/settings_screen.dart';
import 'package:whatsfordinner/screens/recipe_details_screen.dart';
import 'package:whatsfordinner/screens/recipe_form_screen.dart';

/// Collection of constant strings containing route names
enum Routes {
  // NOTE: Use this for top level navigation paths only
  exploreScreen(path: '/explore_screen'),
  rouletteScreen(path: '/roulette_screen'),
  settingsScreen(path: '/settings_screen'),
  cookbookScreen(path: '/');

  final String path;

  const Routes({this.path = "/"});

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
    initialLocation: Routes.cookbookScreen.path,
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return AdaptiveLayout(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.cookbookScreen.path,
                builder: (context, state) {
                  return CookbookScreen();
                },
                routes: [
                  GoRoute(
                    path: "recipe/add",
                    builder: (context, state) {
                      return RecipeFormScreen(mode: RecipeFormMode.add);
                    },
                  ),
                  GoRoute(
                    path: "recipe/:id",
                    builder: (context, state) {
                      final int id = int.parse(state.pathParameters["id"]!);
                      final RecipeSource source = state.extra as RecipeSource;

                      return RecipeDetailsScreen(recipeId: id, source: source);
                    },
                  ),
                  GoRoute(
                    path: "recipe/:id/edit",
                    builder: (context, state) {
                      final int id = int.parse(state.pathParameters["id"]!);

                      return RecipeFormScreen(
                        mode: RecipeFormMode.edit,
                        recipeId: id,
                      );
                    },
                  ),
                ],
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
                routes: [
                  GoRoute(
                    path: "recipe/:id",
                    builder: (context, state) {
                      final int id = int.parse(state.pathParameters["id"]!);
                      final RecipeSource source = state.extra as RecipeSource;

                      return RecipeDetailsScreen(recipeId: id, source: source);
                    },
                  ),
                ],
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
                routes: [
                  GoRoute(
                    path: "recipe/:id",
                    builder: (context, state) {
                      final int id = int.parse(state.pathParameters["id"]!);
                      final RecipeSource source = state.extra as RecipeSource;
                      return RecipeDetailsScreen(recipeId: id, source: source);
                    },
                  ),
                ],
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
        ],
      ),
    ],
  );
}
