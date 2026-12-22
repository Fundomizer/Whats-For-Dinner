import 'package:flutter/material.dart';
import 'package:whatsfordinner/data/models/tag.dart';

/// Displays Tag objects into a Pill shaped Chip
class AppTagsList extends StatefulWidget {
  List<Tag>? chosenTags = [];

  /// Custom `onDeleted` callback for the Chip
  void Function(Tag tag)? onDelete;

  /// Custom leading widget
  Widget? leading;

  double spacing;
  double runSpacing;
  WrapAlignment wrapAlignment;

  AppTagsList({
    super.key,
    this.chosenTags,
    this.onDelete,
    this.leading,
    this.runSpacing = 5,
    this.spacing = 8,
    this.wrapAlignment = WrapAlignment.start,
  });

  @override
  State<StatefulWidget> createState() => _AppTagsListState();
}

class _AppTagsListState extends State<AppTagsList> {
  @override
  Widget build(BuildContext context) {
    return Wrap(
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
      ],
    );
  }
}
