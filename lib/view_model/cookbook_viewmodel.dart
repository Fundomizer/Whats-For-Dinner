import 'dart:io';

import 'package:flutter/material.dart';
import 'package:whatsfordinner/data/models/recipe.dart';
import 'package:whatsfordinner/main.dart';
import 'package:whatsfordinner/services/image_services.dart';
import 'package:whatsfordinner/services/local_services.dart';

class CookbookViewmodel extends ChangeNotifier {
  String? errorMessage;
  bool isLoading;
  final LocalServices _services = getIt<LocalServices>();
  final ImageServices _imageServices = getIt<ImageServices>();

  String searchQuery = '';

  CookbookViewmodel({this.errorMessage, this.isLoading = false});

  Stream<List<RecipePreview>> get recipes {
    final recipes = _services.fetchRecipes();

    if (searchQuery.isEmpty) {
      return recipes;
    }

    return recipes.map(
      (list) => list
          .where((recipe) => recipe.name.toLowerCase().contains(searchQuery))
          .toList(),
    );
  }

  Future<bool> deleteRecipe(int id) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      // Delete image related to recipe first
      Recipe recipe = await _services.fetchRecipe(id);

      if (recipe.imageUri != null) {
        File file = await _imageServices.getImageFile(recipe.imageUri!);
        _imageServices.deleteImage(file.path);
      }

      // Delete the recipe itself
      int rows = await _services.deleteRecipe(id);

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
