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
  final double height;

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
    this.height = 34,
  });

  @override
  Widget build(BuildContext context) {
    return SegmentedButton<T>(
      style: SegmentedButton.styleFrom(
        alignment: Alignment.center,
        visualDensity: VisualDensity(
          vertical: ((height - 40) / 4).clamp(-4.0, 4.0),
        ),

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
