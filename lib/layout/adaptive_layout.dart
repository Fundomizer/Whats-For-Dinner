import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:whatsfordinner/widgets/sidebar.dart';

class AdaptiveLayout extends StatefulWidget {
  final StatefulNavigationShell navigationShell;
  const AdaptiveLayout({super.key, required this.navigationShell});

  @override
  State<AdaptiveLayout> createState() => _AdaptiveLayoutState();
}

class _AdaptiveLayoutState extends State<AdaptiveLayout> {
  final List<NavigationRailDestination> _navigationButtons = [
    // TODO change icons later on to the more appropriate ones
    NavigationRailDestination(icon: Icon(Icons.home), label: Text("")),
    NavigationRailDestination(icon: Icon(Icons.book), label: Text("")),
    NavigationRailDestination(icon: Icon(Icons.explore), label: Text("")),
    NavigationRailDestination(icon: Icon(Icons.shuffle), label: Text("")),
    NavigationRailDestination(icon: Icon(Icons.settings), label: Text("")),
  ];

  void onNavigationSelect(int index) {
    widget.navigationShell.goBranch(index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox.expand(
        child: Row(
          mainAxisSize: MainAxisSize.max,
          children: [
            Sidebar(
              selectedIndex: widget.navigationShell.currentIndex,
              onDestinationSelected: onNavigationSelect,
              navigationDestinations: _navigationButtons,
              labelType: NavigationRailLabelType.none,
            ),
            VerticalDivider(thickness: 1, width: 1),
            Expanded(child: widget.navigationShell),
          ],
        ),
      ),
    );
  }
}
