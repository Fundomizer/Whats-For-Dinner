import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:whatsfordinner/enums/menu_item_values.dart';
import 'package:whatsfordinner/enums/recipe_source.dart';
import 'package:whatsfordinner/routes/router.dart';
import 'package:whatsfordinner/view_model/cookbook_viewmodel.dart';
import 'package:whatsfordinner/widgets/app_searchbar.dart';
import 'package:whatsfordinner/widgets/modals/confirmation_dialog.dart';
import 'package:whatsfordinner/widgets/modals/tags_selector_modal.dart';
import 'package:whatsfordinner/widgets/recipe_list.dart';
import 'package:whatsfordinner/widgets/top_bar.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CookbookScreen extends StatefulWidget {
  const CookbookScreen({super.key});

  @override
  State<StatefulWidget> createState() => _CooksookScreenState();
}

class _CooksookScreenState extends State<CookbookScreen> {
  final CookbookViewmodel _viewModel = CookbookViewmodel();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TopBar(titleText: "Cook book"),
      floatingActionButton: FloatingActionButton(
        heroTag: "addRecipe",
        onPressed: () {
          context.push("${Routes.cookbookScreen.path}recipe/add");
        },
        child: Icon(Icons.add),
      ),
      body: ListenableBuilder(
        listenable: _viewModel,
        builder: (context, child) {
          return Column(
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
                        builder: (context, controller) {
                          return AppSearchbar(
                            controller: controller,
                            onSubmit: (searchQuery) {
                              setState(() {
                                _viewModel.searchQuery = searchQuery;
                              });
                            },
                            trailing: <Widget>[
                              if (_viewModel.searchQuery.isNotEmpty)
                                IconButton(
                                  onPressed: () {
                                    if (controller.text.isNotEmpty) {
                                      setState(() {
                                        _viewModel.searchQuery = '';
                                        controller.clear();
                                      });
                                    }
                                  },
                                  icon: Icon(Icons.close),
                                ),
                            ],
                          );
                        },
                        suggestionsBuilder: (context, controller) => [],
                      ),
                    ),
                  ),
                ],
              ),

              Padding(
                padding: EdgeInsetsGeometry.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                child: Row(
                  spacing: 15,
                  children: [
                    tagSelector(),
                    Expanded(
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 5,
                        children:
                            _viewModel.chosenFilters
                                ?.map(
                                  (tag) => Chip(
                                    label: Text(tag.name),
                                    shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadiusGeometry.circular(25),
                                    ),
                                    onDeleted: () {
                                      setState(() {
                                        _viewModel.chosenFilters!.remove(tag);
                                      });
                                    },
                                  ),
                                )
                                .toList() ??
                            [],
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Center(
                  child: StreamBuilder(
                    stream: _viewModel.recipes,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return SizedBox.fromSize(
                          size: Size(50, 50),
                          child: CircularProgressIndicator(),
                        );
                      }

                      if (snapshot.hasError) {
                        return Center(
                          child: Text(
                            // TODO add proper error handling here later on
                            "Error loading recipes. Might be a problem with the Stream: ${snapshot.error.toString()}",
                          ),
                        );
                      }

                      final recipes = snapshot.data ?? [];

                      if (recipes.isEmpty) {
                        return Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset("lib/assets/icons/dog_empty.svg"),
                            Text("Wow such empty. Create some recipes"),
                          ],
                        );
                      }

                      return RecipeList(
                        recipes: recipes,
                        onRecipeTap: (recipe) {
                          final int recipeId = recipe.id;
                          context.push(
                            "${Routes.cookbookScreen.path}recipe/$recipeId",
                            extra: RecipeSource.local,
                          );
                        },
                        trailingBuilder: (recipe) {
                          return PopupMenuButton(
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
                                    "${Routes.cookbookScreen.path}recipe/${recipe.id}/edit",
                                  );
                                  break;
                                case PopupItemValue.delete:
                                  final confirm = await showConfirmationDialog(
                                    context,
                                    title: "Delete recipe",
                                    message: "Are you sure you want to delete the recipe?",
                                  );

                                  if (confirm != null && confirm) {
                                    _viewModel.deleteRecipe(recipe.id);
                                  }
                                  break;
                              }
                            },
                          );
                        },
                      );
                    },
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget tagSelector() {
    return StreamBuilder(
      stream: _viewModel.availableTags,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return SizedBox.fromSize(
            size: Size(50, 50),
            child: CircularProgressIndicator(),
          );
        }

        if (snapshot.hasError) {
          return Center(
            child: Text(
              // TODO add proper error handling
              "Error loading tags. Might be a problem with the Stream: ${snapshot.error.toString()}",
            ),
          );
        }

        final tags = snapshot.data;
        TagsSelectorModal modal = TagsSelectorModal(
          availableTags: tags!,
          onApply: _viewModel.loadChosenFilters,
          currentTags: _viewModel.chosenFilters,
        );

        return FilledButton(
          onPressed: () => TagsSelectorModal.show(context, modal),
          child: Text("Choose filters"),
        );
      },
    );
  }
}
