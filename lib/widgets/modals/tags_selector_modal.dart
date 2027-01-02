import 'package:chips_choice/chips_choice.dart';
import 'package:flutter/material.dart';
import 'package:modals/modals.dart';
import 'package:whatsfordinner/data/models/tag.dart';
import 'package:whatsfordinner/enums/recipe_tags.dart';
import 'package:whatsfordinner/style/theme.dart';

class TagsSelectorModal extends StatefulWidget {
  final List<Tag> availableTags;
  final List<Tag>? currentTags;
  final void Function(List<Tag> selectedTags)? onApply;

  const TagsSelectorModal({
    super.key,
    required this.availableTags,
    this.onApply,
    this.currentTags,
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
  late final List<Tag> selectedTags;
  final List<Color> typeColors = [
    Color.fromRGBO(205, 217, 109, 1),
    Color.fromRGBO(233, 205, 195, 1),
    Color.fromRGBO(221, 216, 236, 1),
    Color.fromRGBO(247, 191, 202, 1),
  ];

  @override
  void initState() {
    super.initState();
    selectedTags = List.of(widget.currentTags ?? []);
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: FractionallySizedBox(
        widthFactor: 0.9,
        heightFactor: 0.9,
        child: Material(
          color: Color.fromRGBO(255, 255, 255, 1),
          borderRadius: BorderRadius.circular(25),
          clipBehavior: Clip.antiAlias,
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

                      return ExpansionTile(
                        title: Text(
                          type.name,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        children: [
                          ChipsChoice<Tag>.multiple(
                            wrapped: true,
                            choiceCheckmark: true,
                            value: selectedTags
                                .where((tag) => tag.type == type)
                                .toList(),
                            onChanged: (value) {
                              setState(() {
                                selectedTags.removeWhere(
                                  (tag) => tag.type == type,
                                );
                                selectedTags.addAll(value);
                              });
                            },
                            choiceStyle: C2ChipStyle.outlined(
                              color: AppTheme.primary,
                              borderRadius: BorderRadiusGeometry.circular(25),
                              borderWidth: 2,
                              selectedStyle: C2ChipStyle.outlined(
                                color: AppTheme.primary,
                                checkmarkColor: AppTheme.primary,
                                checkmarkStyle: C2ChipCheckmarkStyle.round,
                                borderWidth: 2,
                                borderRadius: BorderRadiusGeometry.circular(25),
                              ),
                              hoveredStyle: C2ChipStyle.toned(
                                borderColor: AppTheme.primary,
                                borderWidth: 2,
                                borderOpacity: 1,
                                borderStyle: BorderStyle.solid,
                              ),
                            ),
                            choiceItems: C2Choice.listFrom<Tag, Tag>(
                              source: typeTags,
                              value: (index, tag) => tag,
                              label: (index, tag) => tag.name,
                            ),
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
                          widget.onApply?.call(selectedTags);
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
