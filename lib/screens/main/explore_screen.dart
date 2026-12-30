import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:whatsfordinner/data/models/recipe.dart';
import 'package:whatsfordinner/enums/recipe_source.dart';
import 'package:whatsfordinner/routes/router.dart';
import 'package:whatsfordinner/view_model/explore_viewmodel.dart';
import 'package:whatsfordinner/widgets/wrappers/app_searchbar.dart';
import 'package:whatsfordinner/widgets/wrappers/app_segmented_button.dart';
import 'package:whatsfordinner/widgets/recipe_grid_view.dart';
import 'package:whatsfordinner/widgets/recipe_list.dart';
import 'package:whatsfordinner/widgets/top_bar.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});
  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  late final RecipeViewModel _viewModel;
  final double searchRowHeight = 50;

  @override
  void initState() {
    super.initState();

    _viewModel = RecipeViewModel();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TopBar(titleText: "Explore Online Recipes"),
      body: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          spacing: 8,
          children: [
            SizedBox(
              height: searchRowHeight,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 8,
                children: [
                  Expanded(
                    child: SearchAnchor(
                      builder:
                          (BuildContext context, SearchController controller) {
                            return AppSearchbar(
                              controller: controller,
                              trailing: [
                                ValueListenableBuilder(
                                  valueListenable: controller,
                                  builder: (context, value, child) {
                                    if (controller.text.isEmpty) {
                                      return SizedBox.shrink();
                                    }
                                    return IconButton(
                                      onPressed: () {
                                        if (controller.text.isNotEmpty) {
                                          setState(() {
                                            controller.clear();
                                            _viewModel.loadByCountry();
                                          });
                                        }
                                      },
                                      icon: Icon(Icons.close),
                                    );
                                  },
                                ),
                              ],
                              onSubmit: (value) {
                                _viewModel.searchQuery = value.trim();
                                if (_viewModel.searchQuery.isNotEmpty) {
                                  _viewModel.loadByName(
                                    recipeName: _viewModel.searchQuery,
                                  );
                                } else {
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
                  ValueListenableBuilder(
                    valueListenable: _viewModel.listView,
                    builder: (context, value, child) {
                      return AppSegmentedButton<bool>(
                        height: searchRowHeight,
                        segments: [
                          ButtonSegment(
                            value: true,
                            icon: Icon(Icons.list_alt_outlined),
                          ),
                          ButtonSegment(
                            value: false,
                            icon: Icon(Icons.grid_view),
                          ),
                        ],
                        selected: <bool>{_viewModel.listView.value},
                        onSelectionChanged: _viewModel.setView,
                      );
                    },
                  ),
                ],
              ),
            ),

            const Divider(height: 1),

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
                    return ValueListenableBuilder<bool>(
                      valueListenable: _viewModel.listView,
                      builder: (context, value, child) {
                        return (_viewModel.listView.value)
                            ? RecipeList(
                                recipes: _viewModel.recipes,
                                onRecipeTap: (recipePreview) {
                                  final int recipeId = recipePreview.id;
                                  context.push(
                                    "${Routes.exploreScreen.path}/recipe/$recipeId",
                                    extra: RecipeSource.mealDb,
                                  );
                                },
                              )
                            : RecipeGridView(
                                recipes: _viewModel.recipes,
                                onTap: onRecipeTap,
                              );
                      },
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void onRecipeTap(RecipePreview recipe) {
    final int recipeId = recipe.id;
    context.push(
      "${Routes.cookbookScreen.path}recipe/$recipeId",
      extra: RecipeSource.local,
    );
  }
}
