import 'package:flutter/material.dart';
import 'package:whatsfordinner/data/models/tag.dart';

/// Displays Tag objects into a Pill shaped Chip
class AppTagsList extends StatefulWidget {
  /// List of tag objects to display as chips
  final List<Tag>? chosenTags;

  final Widget? leading;

  final Widget? trailing;

  /// Custom `onDeleted` callback for when a chip is removed
  final Function(Tag tag)? onDelete;
  final double spacing;
  final double runSpacing;
  final WrapAlignment wrapAlignment;
  final WrapCrossAlignment wrapCrossAlignment;
  final Clip clipBehavior;
  final Axis direction;
  final WrapAlignment runAlignment;
  final TextDirection textDirection;
  final VerticalDirection verticalDirection;

  const AppTagsList({
    super.key,
    this.chosenTags,
    this.onDelete,
    this.leading,
    this.trailing,
    this.runSpacing = 5,
    this.spacing = 8,
    this.wrapAlignment = WrapAlignment.start,
    this.wrapCrossAlignment = WrapCrossAlignment.start,
    this.clipBehavior = Clip.none,
    this.direction = Axis.horizontal,
    this.runAlignment = WrapAlignment.start,
    this.textDirection = TextDirection.ltr,
    this.verticalDirection = VerticalDirection.down,
  });

  @override
  State<StatefulWidget> createState() => _AppTagsListState();
}

class _AppTagsListState extends State<AppTagsList> {
  @override
  Widget build(BuildContext context) {
    return Wrap(
      clipBehavior: widget.clipBehavior,
      crossAxisAlignment: widget.wrapCrossAlignment,
      direction: widget.direction,
      runAlignment: widget.runAlignment,
      textDirection: widget.textDirection,
      verticalDirection: widget.verticalDirection,
      spacing: widget.spacing,
      runSpacing: widget.runSpacing,
      alignment: widget.wrapAlignment,
      children: [
        if (widget.leading != null) widget.leading!,

        ...widget.chosenTags?.map(
              (tag) => Chip(
                label: Text(tag.name),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(50),
                ),
                onDeleted: (widget.onDelete != null)
                    ? () => widget.onDelete?.call(tag)
                    : null,
              ),
            ) ??
            [],

        if (widget.trailing != null) widget.trailing!,
      ],
    );
  }
}
