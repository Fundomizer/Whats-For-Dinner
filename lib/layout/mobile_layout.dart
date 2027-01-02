import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:whatsfordinner/style/theme.dart';
import 'package:whatsfordinner/style/typography.dart';

class MobileLayout extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  MobileLayout({super.key, required this.navigationShell});

  final List<NavigationDestination> _navItems = [
    const NavigationDestination(
      icon: Icon(Icons.book),
      selectedIcon: Icon(Icons.book_outlined),
      label: "Cookbook",
    ),
    const NavigationDestination(
      icon: Icon(Icons.explore),
      selectedIcon: Icon(Icons.explore_outlined),
      label: "Explore",
    ),
    const NavigationDestination(
      icon: Icon(Icons.shuffle),
      selectedIcon: Icon(Icons.shuffle_outlined),
      label: "Roulette",
    ),
    const NavigationDestination(
      icon: Icon(Icons.settings),
      selectedIcon: Icon(Icons.settings_outlined),
      label: "Settings",
    ),
  ];

  void onNavigationSelect(int index) => navigationShell.goBranch(index);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox.expand(child: navigationShell),
      bottomNavigationBar: NavigationBarTheme(
        data: NavigationBarThemeData(
          iconTheme: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return const IconThemeData(color: Colors.blueGrey);
            }
            return const IconThemeData(color: Colors.white);
          }),
          labelTextStyle: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return AppTypography.labelSmall.copyWith(color: Colors.white);
            }
            return AppTypography.labelSmall.copyWith(color: Colors.transparent);
          }),
          backgroundColor: AppTheme.primary,
          labelBehavior: NavigationDestinationLabelBehavior.onlyShowSelected,
        ),
        child: NavigationBar(
          destinations: _navItems,
          selectedIndex: navigationShell.currentIndex,
          onDestinationSelected: onNavigationSelect,
        ),
      ),
    );
  }
}
