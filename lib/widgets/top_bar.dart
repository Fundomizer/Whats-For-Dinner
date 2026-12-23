import 'package:flutter/material.dart';

// TODO implement the other properties of the Appbar later on
//  for better reusability and control
class TopBar extends StatelessWidget implements PreferredSizeWidget {
  final String titleText;
  final double horizontalPadding;
  final double verticalPadding;

  /// List of widgets that would be put at the right side of the topbar
  final List<Widget>? trailing;

  const TopBar({
    super.key,
    required this.titleText,
    this.horizontalPadding = 20,
    this.verticalPadding = 20,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Semantics(
        header: true,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: horizontalPadding,
            vertical: verticalPadding,
          ),
          child: Text(titleText, style: Theme.of(context).textTheme.titleLarge),
        ),
      ),
      bottom: PreferredSize(
        preferredSize: Size.fromHeight(1.0),
        child: Divider(height: 1, thickness: 1),
      ),
      actions: trailing,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
