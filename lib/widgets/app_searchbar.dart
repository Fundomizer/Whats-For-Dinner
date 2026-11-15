import 'package:flutter/material.dart';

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

  const AppSearchbar({
    super.key,
    this.leading = const Icon(Icons.search),
    this.trailing,
    this.onSubmit,
    this.onChange,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return SearchBar(
      controller: controller,
      leading: leading,
      padding: WidgetStatePropertyAll(EdgeInsets.symmetric(horizontal: 20)),
      trailing: trailing,
      shadowColor: WidgetStatePropertyAll(Colors.transparent),
      onSubmitted: onSubmit,
      onChanged: onChange,
    );
  }
}
