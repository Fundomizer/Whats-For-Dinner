import 'package:flutter/material.dart';
import 'package:whatsfordinner/data/models/recipe.dart';

class CookbookViewmodel extends ChangeNotifier {
  Exception? error;
  bool isLoading;
  List<RecipePreview> recipes = [];

  CookbookViewmodel({this.error, this.isLoading = false});

  Future<void> loadRecipes() async {
    isLoading = true;
    error = null;
  }
}
