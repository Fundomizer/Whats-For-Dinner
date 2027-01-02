import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_carousel_widget/flutter_carousel_widget.dart';
import 'package:go_router/go_router.dart';
import 'package:whatsfordinner/data/models/recipe.dart';
import 'package:whatsfordinner/data/models/tag.dart';
import 'package:whatsfordinner/enums/recipe_source.dart';
import 'package:whatsfordinner/enums/widget_variants/app_button_variants.dart';
import 'package:whatsfordinner/routes/router.dart';
import 'package:whatsfordinner/style/theme.dart';
import 'package:whatsfordinner/view_model/roulette_viewmodel.dart';
import 'package:whatsfordinner/widgets/wrappers/app_button.dart';
import 'package:whatsfordinner/widgets/wrappers/app_chips_list.dart';
import 'package:whatsfordinner/widgets/wrappers/app_image.dart';
import 'package:whatsfordinner/widgets/wrappers/app_streambuilder.dart';
import 'package:whatsfordinner/widgets/modals/tags_selector_modal.dart';
import 'package:whatsfordinner/widgets/top_bar.dart';

class RouletteScreen extends StatefulWidget {
  const RouletteScreen({super.key});

  @override
  State<StatefulWidget> createState() => _RouletteScreenState();
}

class _RouletteScreenState extends State<RouletteScreen> {
  final RouletteViewmodel _viewModel = RouletteViewmodel();
  List<RecipePreview> _currentRecipes = [];
  ValueNotifier<bool> isSpinning = ValueNotifier(false);
  ValueNotifier<bool> skipAnimation = ValueNotifier(false);
  FlutterCarouselController carouselController = FlutterCarouselController();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TopBar(titleText: "Random Recipe"),

      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.symmetric(vertical: 10, horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: 8,
            children: [
              SizedBox(
                width: double.infinity,
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        "Don't know what to cook? Try doing a roulette",
                        style: Theme.of(context).textTheme.bodyLarge,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              Row(
                spacing: 5,
                children: [
                  tagSelector(),

                  ValueListenableBuilder(
                    valueListenable: skipAnimation,
                    builder: (context, value, child) {
                      return Row(
                        spacing: 2,
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Checkbox(
                            value: skipAnimation.value,
                            onChanged: (value) {
                              skipAnimation.value = value!;
                            },
                            visualDensity: VisualDensity.compact,
                          ),
                          Text("Skip animation"),
                        ],
                      );
                    },
                  ),
                ],
              ),
              Row(
                children: [
                  ListenableBuilder(
                    listenable: _viewModel,
                    builder: (context, child) {
                      return AppTagsList(
                        wrapCrossAlignment: WrapCrossAlignment.center,
                        chosenTags: _viewModel.chosenFilters,
                        onDelete: _viewModel.removeFilter,
                        leading: (_viewModel.chosenFilters.isNotEmpty)
                            ? Text("Including filters:")
                            : null,
                        trailing: (_viewModel.chosenFilters.isNotEmpty)
                            ? AppButton(
                                onPress: _viewModel.clearFilters,
                                label: Text(
                                  "Clear all",
                                  style: TextStyle(
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                                variant: AppButtonVariants.shapeless,
                              )
                            : null,
                      );
                    },
                  ),
                ],
              ),
              Divider(height: 1),
              ListenableBuilder(
                listenable: _viewModel,
                builder: (context, child) {
                  return AppStreamBuilder<List<RecipePreview>>(
                    stream: _viewModel.recipes,
                    builder: (context, data) {
                      _currentRecipes = data;
                      return Column(
                        spacing: 10,
                        children: [
                          if (data.isEmpty)
                            Text(
                              "My oh my! No recipes found. Try adding more recipes or fixing your filters",
                            )
                          else
                            LayoutBuilder(
                              builder: (context, constraints) {
                                final double margin;

                                if (constraints.maxWidth < 300) {
                                  margin = 0;
                                } else if (constraints.maxWidth < 600) {
                                  margin = 50;
                                } else {
                                  margin = 100;
                                }

                                return Container(
                                  margin: EdgeInsets.symmetric(
                                    horizontal: margin,
                                  ),
                                  child: recipeCarousel(data, context),
                                );
                              },
                            ),
                          ValueListenableBuilder(
                            valueListenable: isSpinning,
                            builder: (context, value, child) => AppButton(
                              variant: AppButtonVariants.filled,
                              label: Text(
                                isSpinning.value ? "Spinning..." : "Spin",
                              ),
                              onPress: (data.length > 1 && !isSpinning.value)
                                  ? () async {
                                      await onSpinPress(data);
                                    }
                                  : null,
                            ),
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> onSpinPress(List<RecipePreview> recipes) async {
    final index = Random().nextInt(recipes.length);
    isSpinning.value = true;
    try {
      if (skipAnimation.value) {
        await handleSkipAnimation(index);
      } else {
        await handleSpinAnimation(index);
      }
    } finally {
      isSpinning.value = false;
    }
  }

  Future<void> handleSpinAnimation(int targetIndex) async {
    if (!carouselController.isAttached || _currentRecipes.isEmpty) return;

    // Play around these settings
    int speedupSteps = 10;
    int slowdownSteps = 12;
    int extraRotations = 8;

    int recipeLength = _currentRecipes.length;
    int currentIndex = carouselController.index;

    final remainingSteps =
        (targetIndex - (currentIndex % recipeLength) + recipeLength) %
        recipeLength;
    final totalSteps = remainingSteps + recipeLength * extraRotations;
    final midpointSteps = totalSteps - speedupSteps - slowdownSteps;

    // Smooth starting point, where the carousel builds up to faster speeds
    for (int i = 0; i < speedupSteps; i++) {
      int duration = 250 - (i * 20);
      await carouselController.nextPage(
        duration: Duration(milliseconds: duration),
        curve: Curves.linear,
      );
    }

    // Mid point where the carousel is moving fast
    for (int i = 0; i < midpointSteps; i++) {
      await carouselController.nextPage(
        duration: Duration(milliseconds: 70),
        curve: Curves.linear,
      );
    }

    // Ending point where the carousel points to the designated recipe
    for (int i = 0; i < slowdownSteps; i++) {
      final duration = 70 + (i * 100);
      await carouselController.nextPage(
        duration: Duration(milliseconds: duration),
        curve: Curves.linear,
      );
    }
  }

  Future<void> handleSkipAnimation(int targetIndex) async {
    carouselController.jumpToPage(targetIndex);
  }

  Widget tagSelector() {
    return AppStreamBuilder<List<Tag>>(
      stream: _viewModel.availableTags,
      builder: (context, snapshot) {
        final tags = snapshot;
        return Row(
          children: [
            AppButton(
              label: Text("Filters"),
              icon: Icon(Icons.filter_list),
              onPress: () {
                final modal = TagsSelectorModal(
                  availableTags: tags,
                  onApply: _viewModel.loadChosenFilters,
                  currentTags: _viewModel.chosenFilters,
                );

                TagsSelectorModal.show(context, modal);
              },
            ),
          ],
        );
      },
    );
  }

  Widget recipeCarousel(List<RecipePreview> recipes, BuildContext context) {
    final recipeCards = recipes.map((recipe) {
      return Card(
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          mouseCursor: SystemMouseCursors.click,
          onTap: () {
            context.push(
              "${Routes.rouletteScreen.path}/recipe/${recipe.id}",
              extra: RecipeSource.local,
            );
          },
          child: Padding(
            padding: EdgeInsetsGeometry.symmetric(vertical: 15, horizontal: 10),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              spacing: 10,
              children: [
                Container(
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(blurStyle: BlurStyle.outer, blurRadius: 5),
                    ],
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  ),
                  child: SizedBox.square(
                    dimension: 200,
                    child: AppImage(imageUri: recipe.imageUri),
                  ),
                ),
                Text(
                  recipe.name,
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        ),
      );
    }).toList();

    return ShaderMask(
      shaderCallback: (Rect bounds) {
        return const LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            Colors.transparent,
            Colors.white,
            Colors.white,
            Colors.transparent,
          ],
          stops: [0.0, 0.20, 0.80, 1.0],
        ).createShader(bounds);
      },
      blendMode: BlendMode.dstIn,
      child: FlutterCarousel(
        controller: carouselController,
        items: recipeCards,
        infinite: true,
        height: 360,
        effect: CarouselEffect.enlarge(factor: 0.5),
        viewportFraction: 0.5,
        indicator: const CarouselIndicator(
          margin: EdgeInsetsGeometry.directional(top: 20),
          painter: CircularSlideIndicator(
            style: SlideIndicatorStyle(
              animated: true,
              activeColor: AppTheme.primary,
              borderColor: Color.fromARGB(80, 0, 0, 0),
              borderWidth: 1,
              inactiveColor: AppTheme.tertiary,
            ),
          ),
        ),
      ),
    );
  }
}
