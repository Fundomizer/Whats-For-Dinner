import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:whatsfordinner/data/models/recipe.dart';
import 'package:whatsfordinner/enums/menu_item_values.dart';
import 'package:whatsfordinner/enums/recipe_source.dart';
import 'package:whatsfordinner/enums/widget_variants/app_button_variants.dart';
import 'package:whatsfordinner/routes/router.dart';
import 'package:whatsfordinner/view_model/cookbook_viewmodel.dart';
import 'package:whatsfordinner/widgets/wrappers/app_button.dart';
import 'package:whatsfordinner/widgets/wrappers/app_chips_list.dart';
import 'package:whatsfordinner/widgets/wrappers/app_searchbar.dart';
import 'package:whatsfordinner/widgets/wrappers/app_segmented_button.dart';
import 'package:whatsfordinner/widgets/wrappers/app_streambuilder.dart';
import 'package:whatsfordinner/widgets/modals/confirmation_dialog.dart';
import 'package:whatsfordinner/widgets/modals/tags_selector_modal.dart';
import 'package:whatsfordinner/widgets/recipe_grid_view.dart';
import 'package:whatsfordinner/widgets/recipe_list.dart';
import 'package:whatsfordinner/widgets/top_bar.dart';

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
      body: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          spacing: 8,
          children: [
            LayoutBuilder(
              builder: (context, constraints) {
                return Column(
                  spacing: 8,
                  children: [
                    SizedBox(
                      height: 50,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        spacing: 8,
                        children: [
                          ListenableBuilder(
                            listenable: _viewModel,
                            builder: (context, child) {
                              return Expanded(child: searchBar());
                            },
                          ),
                          if (constraints.maxWidth > 600) ...[
                            tagSelector(),
                            switchView(VisualDensity(vertical: 2)),
                          ],
                        ],
                      ),
                    ),
                    if (constraints.maxWidth <= 600)
                      SizedBox(
                        height: 40,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          spacing: 8,
                          children: [
                            tagSelector(),
                            switchView(VisualDensity(vertical: 0)),
                          ],
                        ),
                      ),
                  ],
                );
              },
            ),

            ListenableBuilder(
              listenable: _viewModel,
              builder: (context, child) {
                if (_viewModel.chosenFilters.isNotEmpty) {
                  return Row(
                    children: [
                      Column(
                        spacing: 8,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Divider(height: 1),
                          const Text("Showing recipe's tagged with:"),
                          AppTagsList(
                            chosenTags: _viewModel.chosenFilters,
                            onDelete: _viewModel.removeFilter,
                            trailing: AppButton(
                              variant: AppButtonVariants.shapeless,
                              label: Text(
                                "clear filters",
                                style: TextStyle(
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                              onPress: _viewModel.clearFilters,
                            ),
                          ),
                        ],
                      ),
                    ],
                  );
                } else {
                  return SizedBox.shrink();
                }
              },
            ),

            const Divider(height: 1),

            ListenableBuilder(
              listenable: _viewModel,
              builder: (context, child) {
                return Expanded(
                  child: Center(
                    child: AppStreamBuilder(
                      stream: _viewModel.recipes,
                      builder: (context, snapshot) {
                        final recipes = snapshot;
                        if (recipes.isEmpty) {
                          return Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                "lib/assets/icons/dog_empty.svg",
                              ),
                              Text("Wow such empty. Create some recipes"),
                            ],
                          );
                        }

                        return ValueListenableBuilder<bool>(
                          valueListenable: _viewModel.listView,
                          builder: (context, isListView, child) {
                            return isListView
                                ? listView(recipes)
                                : gridView(recipes);
                          },
                        );
                      },
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget tagSelector() {
    return AppStreamBuilder(
      stream: _viewModel.availableTags,
      builder: (context, snapshot) {
        final tags = snapshot;

        TagsSelectorModal modal = TagsSelectorModal(
          availableTags: tags,
          onApply: _viewModel.loadChosenFilters,
          currentTags: _viewModel.chosenFilters,
        );

        return AppButton(
          onPress: () => TagsSelectorModal.show(context, modal),
          label: const Text("Filters"),
          icon: const Icon(Icons.filter_list),
        );
      },
    );
  }

  Widget searchBar() {
    return SearchAnchor(
      builder: (context, controller) {
        return AppSearchbar(
          controller: controller,
          onSubmit: (searchQuery) {
            setState(() {
              _viewModel.searchQuery = searchQuery.trim();
            });
          },
          trailing: <Widget>[
            ValueListenableBuilder<TextEditingValue>(
              valueListenable: controller,
              builder: (context, value, child) {
                if (value.text.isEmpty) {
                  return const SizedBox.shrink();
                }

                return IconButton(
                  onPressed: () {
                    controller.clear();
                    if (_viewModel.searchQuery.trim().isNotEmpty) {
                      setState(() {
                        _viewModel.searchQuery = '';
                      });
                    }
                  },
                  icon: const Icon(Icons.close),
                );
              },
            ),
          ],
        );
      },
      suggestionsBuilder: (context, controller) => [],
    );
  }

  Widget switchView(VisualDensity height) {
    return ValueListenableBuilder(
      valueListenable: _viewModel.listView,
      builder: (context, value, child) {
        return AppSegmentedButton<bool>(
          visualDensity: height,
          expandedInsets: null,
          segments: [
            const ButtonSegment(
              value: true,
              icon: Icon(Icons.list_alt_outlined),
            ),
            const ButtonSegment(value: false, icon: Icon(Icons.grid_view)),
          ],
          selected: <bool>{_viewModel.listView.value},
          onSelectionChanged: _viewModel.setView,
        );
      },
    );
  }

  Widget listView(List<RecipePreview> recipes) {
    return RecipeList(
      recipes: recipes,
      onRecipeTap: onRecipeTap,
      trailingBuilder: (recipe) {
        return popupMenu(recipe);
      },
    );
  }

  Widget gridView(List<RecipePreview> recipes) {
    return RecipeGridView(
      recipes: recipes,
      menuBuilder: (recipe) => popupMenu(recipe),
      onTap: onRecipeTap,
    );
  }

  Widget popupMenu(RecipePreview recipe) {
    return PopupMenuButton(
      itemBuilder: (context) {
        return [
          PopupMenuItem(
            value: PopupItemValue.edit,
            child: ListTile(leading: Icon(Icons.edit), title: Text("Edit")),
          ),
          PopupMenuItem(
            value: PopupItemValue.delete,
            child: ListTile(leading: Icon(Icons.delete), title: Text("Delete")),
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
  }

  void onRecipeTap(RecipePreview recipe) {
    final int recipeId = recipe.id;
    context.push(
      "${Routes.cookbookScreen.path}recipe/$recipeId",
      extra: RecipeSource.local,
    );
  }
}
