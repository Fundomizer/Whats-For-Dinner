import 'package:flutter/material.dart';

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
