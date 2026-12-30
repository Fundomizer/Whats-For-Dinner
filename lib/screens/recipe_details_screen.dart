import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:whatsfordinner/enums/menu_item_values.dart';
import 'package:whatsfordinner/enums/recipe_source.dart';
import 'package:whatsfordinner/routes/router.dart';
import 'package:whatsfordinner/style/typography.dart';
import 'package:whatsfordinner/view_model/recipe_details_viewmodel.dart';
import 'package:whatsfordinner/widgets/wrappers/app_chips_list.dart';
import 'package:whatsfordinner/widgets/wrappers/app_image.dart';
import 'package:whatsfordinner/widgets/modals/confirmation_dialog.dart';
import 'package:whatsfordinner/widgets/top_bar.dart';

class RecipeDetailsScreen extends StatefulWidget {
  final int recipeId;
  final RecipeSource source;
  const RecipeDetailsScreen({
    super.key,
    required this.recipeId,
    this.source = RecipeSource.local,
  });

  @override
  State<StatefulWidget> createState() => _RecipeDetailsScreenState();
}

class _RecipeDetailsScreenState extends State<RecipeDetailsScreen> {
  late final int _recipeId;
  late final RecipeDetailsViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _recipeId = widget.recipeId;
    _viewModel = RecipeDetailsViewModel();

    switch (widget.source) {
      case RecipeSource.local:
        _viewModel.loadLocalRecipe(_recipeId);
        break;
      case RecipeSource.mealDb:
        _viewModel.loadOnlineRecipe(_recipeId);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TopBar(
        titleText: "Recipe details",
        trailing: [
          if (widget.source == RecipeSource.local)
            PopupMenuButton(
              itemBuilder: (context) {
                return [
                  PopupMenuItem(
                    value: PopupItemValue.edit,
                    child: ListTile(
                      leading: Icon(Icons.edit),
                      title: Text("Edit"),
                    ),
                  ),
                  PopupMenuItem(
                    value: PopupItemValue.delete,
                    child: ListTile(
                      leading: Icon(Icons.delete),
                      title: Text("Delete"),
                    ),
                  ),
                ];
              },
              onSelected: (value) async {
                switch (value) {
                  case PopupItemValue.edit:
                    context.push(
                      "${Routes.cookbookScreen.path}/recipe/${_viewModel.recipe!.id}/edit",
                    );

                    break;
                  case PopupItemValue.delete:
                    final confirm = await showConfirmationDialog(
                      context,
                      title: "Delete recipe",
                      message: "Are you sure you want to delete the recipe?",
                    );

                    if (confirm != null && confirm) {
                      _viewModel.deleteRecipe(_viewModel.recipe!.id);
                      context.pop();
                    }

                    break;
                }
              },
            ),
        ],
      ),
      body: Column(
        spacing: 5.0,
        children: [
          Expanded(
            child: ListenableBuilder(
              listenable: _viewModel,
              builder: (context, child) {
                if (_viewModel.isLoading) {
                  return Center(
                    child: SizedBox.fromSize(
                      size: Size(50, 50),
                      child: const CircularProgressIndicator(),
                    ),
                  );
                } else if (_viewModel.error != null) {
                  return Text("Error ${_viewModel.error}");
                }

                return SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsetsGeometry.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    child: Column(
                      spacing: 10,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _viewModel.recipe!.name,
                          style: AppTypography.titleLarge,
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              clipBehavior: Clip.antiAlias,
                              decoration: const BoxDecoration(
                                boxShadow: [
                                  // Will act as outlines cuz the clip behaviour clips out the border too for some reason
                                  BoxShadow(offset: Offset(0, 1)),
                                  BoxShadow(offset: Offset(0, -1)),
                                  BoxShadow(offset: Offset(1, 0)),
                                  BoxShadow(offset: Offset(-1, 0)),
                                ],
                                borderRadius: BorderRadius.all(
                                  Radius.circular(10),
                                ),
                              ),
                              child: SizedBox.square(
                                dimension: 150,
                                child: AppImage(
                                  imageUri: _viewModel.recipe!.imageUri,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const Divider(height: 1),

                        if (_viewModel.recipe?.tags != null &&
                            _viewModel.recipe!.tags!.isNotEmpty) ...[
                          AppTagsList(
                            wrapCrossAlignment: WrapCrossAlignment.center,
                            leading: Text(
                              "Tags: ",
                              style: AppTypography.bodyMedium,
                            ),
                            chosenTags: _viewModel.recipe?.tags ?? [],
                          ),
                          const Divider(height: 1),
                        ],

                        if (_viewModel.recipe!.description != null) ...[
                          Text(
                            "Description",
                            style: AppTypography.headlineMedium,
                          ),
                          Text("${_viewModel.recipe!.description}"),
                        ],

                        if (_viewModel.recipe!.instruction != null) ...[
                          Text(
                            "Instructions",
                            style: AppTypography.headlineMedium,
                          ),
                          Text("${_viewModel.recipe!.instruction}"),
                        ],
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
