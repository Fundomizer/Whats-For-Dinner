import 'package:flutter/material.dart';
import 'package:whatsfordinner/data/models/recipe.dart';
import 'package:whatsfordinner/main.dart';
import 'package:whatsfordinner/services/local_services.dart';

class CookbookViewmodel extends ChangeNotifier {
  Exception? error;
  bool isLoading;
  List<RecipePreview> recipes = [];
  final LocalServices _services = getIt<LocalServices>();

  CookbookViewmodel({this.error, this.isLoading = false}) {
    loadRecipes();
  }

  Future<void> loadRecipes() async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      recipes = await _services.fetchRecipes();
    } on Exception catch (exception) {
      // TODO expand on error handling later on
      error = exception;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> deleteRecipe(int id) async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      await _services.deleteRecipe(id);
    } on Exception catch (exception) {
      // TODO expand on error handling later on
      error = exception;
    } finally {
      await loadRecipes(); // TODO, there's probably a better way to update the list rather than loading in all the recipes again
      isLoading = false;
      notifyListeners();
    }
  }
}
