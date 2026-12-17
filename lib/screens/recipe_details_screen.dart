import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:whatsfordinner/enums/menu_item_values.dart';
import 'package:whatsfordinner/enums/recipe_source.dart';
import 'package:whatsfordinner/routes/router.dart';
import 'package:whatsfordinner/view_model/recipe_details_viewmodel.dart';
import 'package:whatsfordinner/widgets/app_image.dart';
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
            child: Center(
              child: ListenableBuilder(
                listenable: _viewModel,
                builder: (context, child) {
                  if (_viewModel.isLoading) {
                    return SizedBox.fromSize(
                      size: Size(50, 50),
                      child: CircularProgressIndicator(),
                    );
                  } else if (_viewModel.error != null) {
                    return Text("Error ${_viewModel.error}");
                  }

                  return SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsetsGeometry.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
                      child: Column(
                        spacing: 10,
                        children: [
                          SizedBox.square(
                            dimension: 150,
                            child: AppImage(
                              imageUri: _viewModel.recipe!.imageUri,
                            ),
                          ),
                          Text(_viewModel.recipe!.name),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            spacing: 5,
                            children:
                                _viewModel.recipe?.tags
                                    ?.map(
                                      (r) => Chip(
                                        label: Text(r.name),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadiusGeometry.circular(25),
                                        ),
                                      ),
                                    )
                                    .toList() ??
                                [],
                          ),

                          if (_viewModel.recipe!.description != null)
                            Text("${_viewModel.recipe!.description}"),

                          if (_viewModel.recipe!.instruction != null)
                            Text("${_viewModel.recipe!.instruction}"),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
