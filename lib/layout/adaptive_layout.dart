import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:whatsfordinner/style/typography.dart';
import 'package:whatsfordinner/widgets/sidebar.dart';
import 'package:whatsfordinner/style/theme.dart';

class AdaptiveLayout extends StatefulWidget {
  final StatefulNavigationShell navigationShell;
  const AdaptiveLayout({super.key, required this.navigationShell});

  @override
  State<AdaptiveLayout> createState() => _AdaptiveLayoutState();
}

class _AdaptiveLayoutState extends State<AdaptiveLayout> {
  final List<NavigationRailDestination> _navigationButtons = [
    NavigationRailDestination(
      icon: Icon(Icons.book),
      label: const Text("Cookbook"),
    ),
    NavigationRailDestination(
      icon: Icon(Icons.explore),
      label: const Text("Explore"),
    ),
    NavigationRailDestination(
      icon: Icon(Icons.shuffle),
      label: const Text("Roulette"),
    ),
    NavigationRailDestination(
      icon: Icon(Icons.settings),
      label: const Text("Settings"),
    ),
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
              backgroundColor: AppTheme.primary,
              selectedIndex: widget.navigationShell.currentIndex,
              onDestinationSelected: onNavigationSelect,
              navigationDestinations: _navigationButtons,
              labelType: NavigationRailLabelType.all,
              unselectedIconTheme: const IconThemeData(color: Colors.white),
              selectedLabelTextStyle: const TextStyle(color: Colors.white)
                  .merge(AppTypography.labelSmall),
              unselectedLabelTextStyle: const TextStyle(color: Colors.black)
                  .merge(AppTypography.labelSmall),
            ),
            VerticalDivider(thickness: 1, width: 1),
            Expanded(child: widget.navigationShell),
          ],
        ),
      ),
    );
  }
}
