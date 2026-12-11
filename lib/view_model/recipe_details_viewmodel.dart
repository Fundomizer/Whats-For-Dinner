import 'dart:io';

import 'package:flutter/material.dart';
import 'package:whatsfordinner/data/models/recipe.dart';
import 'package:whatsfordinner/main.dart';
import 'package:whatsfordinner/services/image_services.dart';
import 'package:whatsfordinner/services/local_services.dart';
import 'package:whatsfordinner/services/online_recipes.dart';

class RecipeDetailsViewModel extends ChangeNotifier {
  Exception? error;
  String? errorMessage;
  bool isLoading;

  Recipe? recipe;
  int recipeId;

  final MealDBService _onlineService = getIt<MealDBService>();
  final LocalServices _localServices = getIt<LocalServices>();
  final ImageServices _imageServices = getIt<ImageServices>();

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

  Future<bool> deleteRecipe(int id) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      // Delete image related to recipe first
      Recipe recipe = await _localServices.fetchRecipe(id);

      if (recipe.imageUri != null) {
        File file = await _imageServices.getImageFile(recipe.imageUri!);
        _imageServices.deleteImage(file.path);
      }

      // Delete the recipe itself
      int rows = await _localServices.deleteRecipe(id);

      if (rows != 1) {
        errorMessage = "Could not delete recipe";
        return false;
      }

      return true;
    } on Exception catch (e) {
      errorMessage = "Unhandled error: $e";
    } finally {
      isLoading = false;
      notifyListeners();
    }

    return false;
  }
}
