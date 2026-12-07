import 'dart:io';

import 'package:flutter/material.dart';
import 'package:whatsfordinner/data/models/recipe.dart';
import 'package:whatsfordinner/main.dart';
import 'package:whatsfordinner/services/local_services.dart';
import 'package:whatsfordinner/services/online_recipes.dart';

class RecipeDetailsViewModel extends ChangeNotifier {
  Exception? error;
  String? errorMessage;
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

  Future<bool> loadOnlineRecipe(int recipeId) async {
    isLoading = true;
    recipe = null;
    notifyListeners();
    try {
      recipe = await _onlineService.fetchById(recipeId);

      if (recipe == null) {
        errorMessage = "Could not load recipe";
        return false;
      }

      return true;
    } on HttpException catch (_) {
      errorMessage =
          "Can't fetch recipe. Please check your internet connection.";
    } on HandshakeException catch (e) {
      errorMessage = "Handshake error: $e";
    } on Exception catch (e) {
      // Unseen errors here
      error = e;
    } finally {
      isLoading = false;
      notifyListeners();
    }
    return false;
  }

  Future<bool> loadLocalRecipe(int recipeId) async {
    isLoading = true;
    errorMessage = null;
    recipe = null;
    notifyListeners();
    try {
      recipe = await _localServices.fetchRecipe(recipeId);
      if (recipe == null) {
        errorMessage = "Could not load recipe";
        return false;
      }

      return true;
    } on Exception catch (e) {
      // Unseen errors here
      errorMessage = "Unknown error: $e";
    } finally {
      isLoading = false;
      notifyListeners();
    }
    return false;
  }
}
