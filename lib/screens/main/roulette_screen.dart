import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_carousel_widget/flutter_carousel_widget.dart';
import 'package:whatsfordinner/data/models/recipe.dart';
import 'package:whatsfordinner/view_model/roulette_viewmodel.dart';
import 'package:whatsfordinner/widgets/app_image.dart';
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
  bool isSpinning = false;
  FlutterCarouselController carouselController = FlutterCarouselController();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (carouselController.isAttached) {
        carouselController.stopAutoPlay();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TopBar(titleText: "Random Recipe"),

      body: ListenableBuilder(
        listenable: _viewModel,

        builder: (context, child) {
          return SingleChildScrollView(
            child: Padding(
              padding: EdgeInsetsGeometry.symmetric(
                vertical: 10,
                horizontal: 20,
              ),
              child: Column(
                children: [
                  Text("Don't know what to cook? Try doing a roulette"),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 10,
                    children: [
                      Text("Choose filters:"),
                      Row(
                        spacing: 8,
                        children: [
                          tagSelector(),
                          ..._viewModel.chosenFilters.map(
                            (filter) => Chip(
                              label: Text(filter.name),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.circular(25),
                              ),
                              onDeleted: () {
                                setState(() {
                                  _viewModel.chosenFilters.remove(filter);
                                });
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 50),
                    child: recipeCarousel(),
                  ),
                  FilledButton(
                    onPressed: () {
                      if (_currentRecipes.length != 1 &&
                          _currentRecipes.isEmpty) {
                        onSpinPress();
                      }
                    },
                    child: Text("Spin roulette"),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void onSpinPress() async {
    if (_currentRecipes.isEmpty) {
      return;
    }

    int index = Random().nextInt(_currentRecipes.length);
    isSpinning = true;
    await handleSpinAnimation(index);
    isSpinning = false;
  }

  Future<void> handleSpinAnimation(int targetIndex) async {
    if (!carouselController.isAttached || _currentRecipes.isEmpty) return;

    // Play around these settings
    int speedupSteps = 10;
    int slowdownSteps = 15;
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
      final duration = 70 + (i * 90);
      await carouselController.nextPage(
        duration: Duration(milliseconds: duration),
        curve: Curves.linear,
      );
    }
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

  Widget recipeCarousel() {
    return StreamBuilder(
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
              "Error loading tags. Might be a problem with the Stream: ${snapshot.error.toString()}",
            ),
          );
        }

        final recipes = snapshot.data ?? [];
        _currentRecipes = recipes;

        if (_currentRecipes.isEmpty) {
          return Text(
            "My oh my! No recipes found. Try adding more recipes or fixing your filters",
          );
        }

        final recipeCards = _currentRecipes.map((recipe) {
          return Card(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              spacing: 10,
              children: [
                Padding(
                  padding: EdgeInsetsGeometry.all(10),
                  child: SizedBox.fromSize(
                    size: Size(200, 200),
                    child: AppImage(imageUri: recipe.imageUri),
                  ),
                ),
                Text(recipe.name),
              ],
            ),
          );
        }).toList();

        return FlutterCarousel(
          controller: carouselController,
          items: recipeCards,
          infinite: true,
          height: 300,
          effect: CarouselEffect.enlarge(factor: 0.5),
          viewportFraction: 0.5,
        );
      },
    );
  }
}
