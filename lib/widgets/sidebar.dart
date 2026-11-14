import 'package:flutter/material.dart';

class Sidebar extends StatelessWidget {
  final int selectedIndex;
  final Function(int index) onDestinationSelected;
  final List<NavigationRailDestination> navigationDestinations;
  final NavigationRailLabelType labelType;

  const Sidebar({
    super.key,
    this.selectedIndex = 0,
    required this.onDestinationSelected,
    required this.navigationDestinations,
    this.labelType = NavigationRailLabelType.all,
  });

  @override
  Widget build(BuildContext context) {
    return NavigationRail(
      labelType: labelType,
      destinations: navigationDestinations,
      selectedIndex: selectedIndex,
      onDestinationSelected: onDestinationSelected,
    );
  }
}
