import 'package:flutter/material.dart';
import 'package:whatsfordinner/style/theme.dart';

/// Handles the visuals of the application's search bar.
///
/// Should be used with a `SearchAnchor`'s builder.
///
/// ```dart
/// SearchAnchor(
///   builder: (context, controller) {
///     return AppSearchbar(controller: controller);
///   },
///   suggestionsBuilder: (context, controller) => <Widget>[],
/// );
/// ```
class AppSearchbar extends StatelessWidget {
  final Widget leading;
  final Iterable<Widget>? trailing;
  final Function(String)? onSubmit;
  final Function(String)? onChange;
  final SearchController? controller;

  final double borderRadius;
  final double minHeight;
  final double maxHeight;

  const AppSearchbar({
    super.key,
    this.leading = const Icon(Icons.search),
    this.trailing,
    this.onSubmit,
    this.onChange,
    this.controller,
    this.borderRadius = 10,
    this.minHeight = 40,
    this.maxHeight = 50,
  });

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(minHeight: minHeight, maxHeight: maxHeight),
      child: SearchBar(
        controller: controller,
        leading: leading,
        padding: const WidgetStatePropertyAll(
          EdgeInsets.symmetric(horizontal: 20),
        ),
        trailing: trailing,
        shadowColor: const WidgetStatePropertyAll(Colors.transparent),
        onSubmitted: onSubmit,
        onChanged: onChange,

        overlayColor: const WidgetStatePropertyAll(Colors.transparent),
        backgroundColor: const WidgetStatePropertyAll(Colors.transparent),
        side: const WidgetStatePropertyAll(BorderSide(width: 0.5)),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(borderRadius),
          ),
        ),
        surfaceTintColor: WidgetStatePropertyAll(AppTheme.surface),
      ),
    );
  }
}
