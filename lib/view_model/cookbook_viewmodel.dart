import 'package:flutter/material.dart';
import 'package:whatsfordinner/data/models/recipe.dart';
import 'package:whatsfordinner/main.dart';
import 'package:whatsfordinner/services/local_services.dart';

class CookbookViewmodel extends ChangeNotifier {
  String? errorMessage;
  bool isLoading;
  final LocalServices _services = getIt<LocalServices>();

  CookbookViewmodel({this.errorMessage, this.isLoading = false});

  Stream<List<RecipePreview>> get recipes => _services.fetchRecipes();

  Future<bool> deleteRecipe(int id) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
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
