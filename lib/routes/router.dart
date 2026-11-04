import 'package:flutter/material.dart';
import 'package:whatsfordinner/models/dish.dart';
import 'package:whatsfordinner/screens/dish_details_screen.dart';
import 'package:whatsfordinner/screens/explore_screen.dart';
import 'package:whatsfordinner/screens/home_screen.dart';
import 'package:whatsfordinner/screens/roulette_screen.dart';
import 'package:whatsfordinner/screens/settings_screen.dart';

/// Collection of constant strings containing route names
enum Routes {
  // NOTE: Use this for top level navigation paths only
  homeScreen('/'),
  exploreScreen('/explore_screen'),
  rouletteScreen('/roulette_screen'),
  settingsScreen('/settings_screen'),

  // None top level navigation paths
  dishDetailsScreen('/dish_details_screen');

  final String path;

  const Routes(this.path);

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
  static Route<dynamic> generateRoutes(RouteSettings settings) {

    final Routes? path = Routes.fromString(settings.name);
    switch (path) {
      case Routes.exploreScreen:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => ExploreScreen(),
        );
      case Routes.rouletteScreen:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => RouletteScreen(),
        );
      case Routes.settingsScreen:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => SettingsScreen(),
        );
      case Routes.dishDetailsScreen:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) {
            final arguments = settings.arguments;

            if (arguments is! Dish) {
              throw ArgumentError(
                'DishDetailsScreen requires a Dish argument.',
              );
            }

            final dish = settings.arguments as Dish;
            return DishDetailsScreen(dish: dish);
          },
        );
      case Routes.homeScreen:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => HomeScreen(),
        );
      default:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) =>
              HomeScreen(), // TODO change this to a screen for showing errors
        );
    }
  }
}
