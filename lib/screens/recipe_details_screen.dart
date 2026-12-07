import 'package:flutter/material.dart';
import 'package:whatsfordinner/enums/recipe_source.dart';
import 'package:whatsfordinner/view_model/recipe_details_viewmodel.dart';
import 'package:whatsfordinner/widgets/app_image.dart';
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
      appBar: TopBar(titleText: "Recipe details"),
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

                  return Padding(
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
                          spacing: 5,
                          children: [
                            if (_viewModel.recipe!.area?.country != null)
                              Chip(
                                label: Text(_viewModel.recipe!.area!.country),
                              ),
                            if (_viewModel.recipe!.categories?.name != null)
                              Chip(
                                label: Text(
                                  _viewModel.recipe!.categories!.name,
                                ),
                              ),
                          ],
                        ),

                        if (_viewModel.recipe!.description != null)
                          Text("${_viewModel.recipe!.description}"),

                        if (_viewModel.recipe!.instruction != null)
                          Text("${_viewModel.recipe!.instruction}"),
                      ],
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
