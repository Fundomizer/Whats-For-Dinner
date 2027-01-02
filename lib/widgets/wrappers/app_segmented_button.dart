import 'package:flutter/material.dart';

class AppSegmentedButton<T> extends StatelessWidget {
  final List<ButtonSegment<T>> segments;
  final Set<T> selected;
  final double borderRadius;
  final Axis direction;
  final bool multiSelectionEnabled;
  final bool emptySelectionAllowed;
  final bool showSelectedIcon;
  final Icon? selectedIcon;
  final EdgeInsets? expandedInsets;
  final void Function(Set<T>)? onSelectionChanged;

  /// Use this to control the Internal widgets inside [SegmentedButton].
  /// This is the only way I found to properly control the inside widgets
  final VisualDensity visualDensity;

  const AppSegmentedButton({
    super.key,
    required this.segments,
    required this.selected,
    this.borderRadius = 10,
    this.direction = Axis.horizontal,
    this.multiSelectionEnabled = false,
    this.emptySelectionAllowed = false,
    this.showSelectedIcon = false,
    this.selectedIcon,
    this.expandedInsets,
    this.onSelectionChanged,
    this.visualDensity = const VisualDensity(vertical: 2),
  });

  @override
  Widget build(BuildContext context) {
    return SegmentedButton<T>(
      style: SegmentedButton.styleFrom(
        alignment: Alignment.center,
        visualDensity: visualDensity,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
      direction: direction,
      multiSelectionEnabled: multiSelectionEnabled,
      emptySelectionAllowed: emptySelectionAllowed,
      showSelectedIcon: showSelectedIcon,
      selectedIcon: selectedIcon,
      expandedInsets: expandedInsets,
      segments: segments,
      selected: selected,
      onSelectionChanged: onSelectionChanged,
    );
  }
}
