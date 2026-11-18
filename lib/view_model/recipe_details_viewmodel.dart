import 'dart:io';

import 'package:flutter/material.dart';
import 'package:whatsfordinner/data/models/recipe.dart';
import 'package:whatsfordinner/main.dart';
import 'package:whatsfordinner/services/online_recipes.dart';

class RecipeDetailsViewModel extends ChangeNotifier {
  Exception? error;
  bool isLoading;
  final MealDBService _service = getIt<MealDBService>();
  Recipe? recipe;
  int recipeId;

  RecipeDetailsViewModel({
    this.error,
    this.isLoading = false,
    required this.recipeId,
  }) {
    loadRecipe(recipeId);
  }

  Future<void> loadRecipe(int recipeId) async {
    isLoading = true;
    error = null;
    notifyListeners();
    try {
      recipe = await _service.fetchById(recipeId);
    } on HttpException catch (e) {
      // TODO add proper exception handling here later on
      error = e;
    } on HandshakeException catch (e) {
      error = e;
    } on Exception catch (e) {
      // Unseen errors here
      error = e;
    }
    isLoading = false;
    notifyListeners();
  }
}
