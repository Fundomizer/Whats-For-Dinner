import 'package:flutter/material.dart';
import 'package:whatsfordinner/routes/router.dart';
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
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();

  final List<String> _screenLabels = [
    "Home",
    "Random Dish",
    "Online Dishes",
    "Settings",
  ];

  List<NavigationRailDestination> _navigationButtons = [];

  @override
  void initState() {
    super.initState();

    _navigationButtons = [
      NavigationRailDestination(
        icon: Icon(Icons.home),
        label: Text(_screenLabels.elementAt(0)),
      ),
      NavigationRailDestination(
        icon: Icon(
          Icons.shuffle,
        ), // TODO change icon to look like a roulette later on
        label: Text(_screenLabels.elementAt(1)),
      ),
      NavigationRailDestination(
        icon: Icon(
          Icons.explore,
        ), // TODO change this to a proper recipe search icon later on
        label: Text(_screenLabels.elementAt(2)),
      ),
      NavigationRailDestination(
        icon: Icon(Icons.settings), // TODO c
        label: Text(_screenLabels.elementAt(3)),
      ),
    ];
  }

  void onNavigationSelect(int index) {
    final List<String> sideBarRoutes = [
      Routes.homeScreen.path,
      Routes.rouletteScreen.path,
      Routes.exploreScreen.path,
      Routes.settingsScreen.path,
    ];

    setState(() {
      _index = index;
    });

    _navigatorKey.currentState?.pushNamed(sideBarRoutes[_index]);
  }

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
              child: Scaffold(
                appBar: AppBar(
                  title: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    child: Text(_screenLabels.elementAt(_index)),
                  ),
                  bottom: PreferredSize(
                    preferredSize: Size.fromHeight(1.0),
                    child: Divider(height: 1, thickness: 1),
                  ),
                ),
                body: Navigator(
                  key: _navigatorKey,
                  onGenerateRoute: AppRouter.generateRoutes,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
