import 'package:flutter/material.dart';

class Sidebar extends StatelessWidget {
  final int selectedIndex;
  final Function(int index) onDestinationSelected;
  final List<NavigationRailDestination> navigationDestinations;
  final NavigationRailLabelType labelType;
  final Color? backgroundColor;
  final IconThemeData? unselectedIconTheme;
  final IconThemeData? selectedIconTheme;
  final TextStyle? selectedLabelTextStyle;
  final TextStyle? unselectedLabelTextStyle;
  const Sidebar({
    super.key,
    this.selectedIndex = 0,
    required this.onDestinationSelected,
    required this.navigationDestinations,
    this.labelType = NavigationRailLabelType.none,
    this.backgroundColor,
    this.unselectedIconTheme,
    this.selectedIconTheme,
    this.selectedLabelTextStyle,
    this.unselectedLabelTextStyle,
  });

  @override
  Widget build(BuildContext context) {
    return NavigationRail(
      backgroundColor: backgroundColor, // Added this line
      labelType: labelType,
      destinations: navigationDestinations,
      selectedIndex: selectedIndex,
      onDestinationSelected: onDestinationSelected,
      unselectedIconTheme: unselectedIconTheme,
      selectedIconTheme: selectedIconTheme,
      selectedLabelTextStyle: selectedLabelTextStyle,
      unselectedLabelTextStyle: unselectedLabelTextStyle,
    );
  }
}
