import 'package:flutter/material.dart';
import 'package:whatsfordinner/data/models/recipe.dart';
import 'package:whatsfordinner/main.dart';
import 'package:whatsfordinner/services/local_services.dart';

class CookbookViewmodel extends ChangeNotifier {
  Exception? error;
  bool isLoading;
  final LocalServices _services = getIt<LocalServices>();

  CookbookViewmodel({this.error, this.isLoading = false});

  Stream<List<RecipePreview>> get recipes => _services.fetchRecipes();
  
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
      isLoading = false;
      notifyListeners();
    }
  }
}
