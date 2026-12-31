import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:whatsfordinner/layout/desktop_layout.dart';
import 'package:whatsfordinner/layout/mobile_layout.dart';

class AppLayout extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const AppLayout({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 600) {
          return MobileLayout(navigationShell: navigationShell);
        }
        return DesktopLayout(navigationShell: navigationShell);
      },
    );
  }
}
