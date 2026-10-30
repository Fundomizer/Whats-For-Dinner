import 'package:flutter/material.dart';

class Sidebar extends StatelessWidget {
  final int _selectedIndex;
  final Function(int index) _onDestinationSelected;
  final List<NavigationRailDestination> _navigationDestinations;
  final NavigationRailLabelType _labelType;

  const Sidebar({
    super.key,
    required this._selectedIndex,
    required this._onDestinationSelected,
    required this._navigationDestinations,
    this._labelType = NavigationRailLabelType.all,
  });

  @override
  Widget build(BuildContext context) {
    return NavigationRail(
      labelType: _labelType,
      destinations: _navigationDestinations,
      selectedIndex: _selectedIndex,
      onDestinationSelected: _onDestinationSelected,
    );
  }
}
