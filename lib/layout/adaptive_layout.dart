import 'package:flutter/material.dart';
import 'package:whatsfordinner/screens/explore_screen.dart';
import 'package:whatsfordinner/screens/home_screen.dart';
import 'package:whatsfordinner/screens/roulette_screen.dart';
import 'package:whatsfordinner/screens/settings_screen.dart';
import 'package:whatsfordinner/widgets/sidebar.dart';

class AdaptiveLayout extends StatefulWidget {
  const AdaptiveLayout({super.key});

  @override
  State<AdaptiveLayout> createState() => _AdaptiveLayoutState();
}

class _AdaptiveLayoutState extends State<AdaptiveLayout> {
  int _index = 0;
  final List<NavigationRailDestination> _navigationButtons = [
    NavigationRailDestination(icon: Icon(Icons.home), label: Text("Home")),
    NavigationRailDestination(
      icon: Icon(
        Icons.shuffle,
      ), // TODO change icon to look like a roulette later on
      label: Text("Random Dish"),
    ),
    NavigationRailDestination(
      icon: Icon(
        Icons.explore,
      ), // TODO change this to a proper recipe search icon later on
      label: Text("Online Dishes"),
    ),
    NavigationRailDestination(
      icon: Icon(Icons.settings),
      label: Text("Settings"),
    ),
  ];
  final List<Widget> _screens = [
    HomeScreen(),
    RouletteScreen(),
    ExploreScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox.expand(
        child: Row(
          mainAxisSize: MainAxisSize.max,
          children: [
            Sidebar(
              selectedIndex: _index,
              onDestinationSelected: onNavigationSelect,
              navigationDestinations: _navigationButtons,
            ),
            VerticalDivider(thickness: 1, width: 1),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: Scaffold(
                  appBar: AppBar(
                    title: Text("Test"),
                    bottom: PreferredSize(
                      preferredSize: Size.fromHeight(1.0),
                      child: Divider(height: 1, thickness: 1),
                    ),
                  ),
                  body: _screens[_index],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void onNavigationSelect(int index) {
    setState(() {
      _index = index;
      print("Navigating to index: .$_index");
    });
  }
}
