import 'package:chips_choice/chips_choice.dart';
import 'package:flutter/material.dart';
import 'package:modals/modals.dart';
import 'package:whatsfordinner/data/models/tag.dart';
import 'package:whatsfordinner/enums/recipe_tags.dart';

class TagsSelectorModal extends StatefulWidget {
  final List<Tag> availableTags;
  final VoidCallback? onApply;

  const TagsSelectorModal({
    super.key,
    required this.availableTags,
    required this.onApply,
  });

  /// Calls `showModal()` and displays the passed modal
  static void show(BuildContext context, TagsSelectorModal modal) {
    showModal(
      ModalEntry.aligned(
        context,
        barrierDismissible: true,
        modalAlignment: Alignment.center,
        barrierColor: Color.fromRGBO(58, 58, 58, 0.5),
        tag: "TagsSelector",
        alignment: Alignment.center,
        child: modal,
      ),
    );
  }

  @override
  State<StatefulWidget> createState() => _TagsSelectorModalState();
}

class _TagsSelectorModalState extends State<TagsSelectorModal> {
  final List<Tag> selectedTags = [];

  @override
  Widget build(BuildContext context) {
    return Center(
      child: FractionallySizedBox(
        widthFactor: 0.9,
        heightFactor: 0.9,
        child: Container(
          decoration: BoxDecoration(
            color: Color.fromRGBO(255, 255, 255, 1),
            borderRadius: BorderRadius.circular(25),
          ),
          child: Padding(
            padding: EdgeInsetsGeometry.symmetric(vertical: 20, horizontal: 40),
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsetsGeometry.symmetric(vertical: 10),
                  child: Text(
                    'Select Tags that apply to the recipe',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),

                Expanded(
                  child: ListView(
                    shrinkWrap: true,
                    // TODO need to optimise this. Small delay when opening the modal
                    children: TagTypes.values.map((type) {
                      final typeTags = widget.availableTags
                          .where((tag) => tag.type == type)
                          .toList();

                      if (typeTags.isEmpty) {
                        return SizedBox.shrink();
                      }

                      return Column(
                        spacing: 8,
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            type.name,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          ChipsChoice<Tag>.multiple(
                            value: typeTags,
                            choiceItems: C2Choice.listFrom<Tag, Tag>(
                              source: typeTags,
                              value: (index, tag) => tag,
                              label: (index, tag) => tag.name,
                            ),
                            wrapped: true,
                            onChanged: (value) {
                              setState(() {
                                selectedTags.removeWhere(
                                  (tag) => tag.type == type,
                                );
                                selectedTags.addAll(value);
                              });
                            },
                          ),
                        ],
                      );
                    }).toList(),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsGeometry.directional(top: 10, bottom: 5),
                  child: Row(
                    spacing: 10,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      FilledButton(
                        onPressed: () {
                          removeModal("TagsSelector");
                        },
                        child: Text("Cancel"),
                      ),
                      FilledButton(
                        onPressed: () {
                          widget.onApply?.call();
                          removeModal("TagsSelector");
                        },
                        child: Text("Apply"),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
