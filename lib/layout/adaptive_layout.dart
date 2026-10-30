import 'package:flutter/material.dart';
import 'package:whatsfordinner/screens/home_screen.dart';
import 'package:whatsfordinner/widgets/sidebar.dart';

class AdaptiveLayout extends StatefulWidget {
  const AdaptiveLayout({super.key});

  @override
  State<AdaptiveLayout> createState() => _AdaptiveLayoutState();
}

class _AdaptiveLayoutState extends State<AdaptiveLayout> {
  int index = 0;
  final List<NavigationRailDestination> _navigationButtons = [
    NavigationRailDestination(icon: Icon(Icons.home), label: Text("Home")),
    NavigationRailDestination(
      icon: Icon(Icons.pallet),
      label: Text("Random Dish"),
    ),
    NavigationRailDestination(
      icon: Icon(Icons.image_search),
      label: Text("Online Dishes"),
    ),
    NavigationRailDestination(
      icon: Icon(Icons.settings),
      label: Text("Settings"),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox.expand(
        child: Row(
          mainAxisSize: MainAxisSize.max,
          children: [
            Sidebar(
              selectedIndex: index,
              onDestinationSelected: onNavigationSelect,
              navigationDestinations: _navigationButtons,
            ),
            Expanded(
              child: Scaffold(
                appBar: AppBar(title: Text("Test")),
                body: HomeScreen(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void onNavigationSelect(int index) {
    setState(() {
      this.index = index;
      print("Navigating to index: $this.$index");
    });
  }
}
