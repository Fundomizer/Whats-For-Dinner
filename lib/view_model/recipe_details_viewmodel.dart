import 'dart:io';

import 'package:flutter/material.dart';
import 'package:whatsfordinner/data/models/recipe.dart';
import 'package:whatsfordinner/main.dart';
import 'package:whatsfordinner/services/local_services.dart';
import 'package:whatsfordinner/services/online_recipes.dart';
import 'package:whatsfordinner/utils/result.dart';

class RecipeDetailsViewModel extends ChangeNotifier {
  Exception? error;
  bool isLoading;
  final MealDBService _onlineService = getIt<MealDBService>();
  final LocalServices _localServices = getIt<LocalServices>();
  Recipe? recipe;
  int recipeId;

  RecipeDetailsViewModel({
    this.error,
    this.isLoading = false,
    this.recipeId = 0,
  });

  Future<void> loadOnlineRecipe(int recipeId) async {
    isLoading = true;
    error = null;
    notifyListeners();
    try {
      recipe = await _onlineService.fetchById(recipeId);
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

  Future<Result<String>> loadLocalRecipe(int recipeId) async {
    isLoading = true;
    error = null;
    notifyListeners();
    try {
      recipe = await _localServices.fetchRecipe(recipeId);
    } on HttpException catch (e) {
      // TODO add proper exception handling here later on
      error = e;
    } on Exception catch (e) {
      // Unseen errors here
      error = e;
      return Failure(value: "Unknown error: $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
    return Failure(value: "Could not load recipe");
  }
}
