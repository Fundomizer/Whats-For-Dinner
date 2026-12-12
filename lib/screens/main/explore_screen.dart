import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:whatsfordinner/enums/recipe_source.dart';
import 'package:whatsfordinner/routes/router.dart';
import 'package:whatsfordinner/view_model/explore_viewmodel.dart';
import 'package:whatsfordinner/widgets/app_searchbar.dart';
import 'package:whatsfordinner/widgets/recipe_list.dart';
import 'package:whatsfordinner/widgets/top_bar.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});
  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  late final RecipeViewModel _viewModel;

  @override
  void initState() {
    super.initState();

    _viewModel = RecipeViewModel();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TopBar(titleText: "Explore Online Recipes"),
      body: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Padding(
                  padding: EdgeInsetsGeometry.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                  child: SearchAnchor(
                    builder:
                        (BuildContext context, SearchController controller) {
                          // TODO improve later on
                          return AppSearchbar(
                            controller: controller,
                            trailing: [
                              if (controller.text.isNotEmpty)
                                IconButton(
                                  onPressed: () {
                                    if (controller.text.isNotEmpty) {
                                      setState(() {
                                        controller.clear();
                                        _viewModel.loadByCountry();
                                      });
                                    }
                                  },
                                  icon: Icon(Icons.close),
                                ),
                            ],
                            onSubmit: (value) {
                              value = value.trim();
                              _viewModel.loadByName(recipeName: value);
                            },
                            onChange: (value) {
                              value = value.trim();
                              if (value.isEmpty) {
                                _viewModel.loadByCountry();
                              }
                            },
                          );
                        },
                    suggestionsBuilder:
                        (BuildContext context, SearchController controller) {
                          return []; // TODO Add in a way to get the recent searches
                        },
                  ),
                ),
              ),
            ],
          ),

          Expanded(
            // Visual logic, displays what is inside _viewModel.recipes
            child: Center(
              child: ListenableBuilder(
                listenable: _viewModel,
                builder: (context, child) {
                  if (_viewModel.isLoading) {
                    return SizedBox.fromSize(
                      size: Size(50, 50),
                      child: CircularProgressIndicator(),
                    );
                  } else if (_viewModel.errorMessage != null) {
                    return Text("${_viewModel.errorMessage}");
                  } else if (_viewModel.recipes.isEmpty) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset("lib/assets/icons/dog_empty.svg"),
                        Text("Wow such empty"),
                      ],
                    );
                  }
                  return RecipeList(
                    recipes: _viewModel.recipes,
                    onRecipeTap: (recipePreview) {
                      final int recipeId = recipePreview.id;
                      context.push(
                        "${Routes.exploreScreen.path}/recipe/$recipeId",
                        extra: RecipeSource.mealDb,
                      );
                    },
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
