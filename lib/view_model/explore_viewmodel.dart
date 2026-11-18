import 'dart:io';

import 'package:flutter/material.dart';
import 'package:whatsfordinner/data/models/recipe.dart';
import 'package:whatsfordinner/main.dart';
import 'package:whatsfordinner/services/online_recipes.dart';
import 'package:whatsfordinner/enums/recipe_tags.dart';

class RecipeViewModel extends ChangeNotifier {
  List<RecipePreview> recipes = [];
  Recipe recipe = Recipe(id: 0, name: '');
  Exception? error;
  bool isLoading;
  final MealDBService _service = getIt<MealDBService>();

  RecipeViewModel({this.error, this.isLoading = false}) {
    loadByCountry();
  }

  Future<void> loadByCountry({Country area = Country.philippines}) async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      recipes = await _service.fetchByArea(area);
    } on HttpException catch (e) {
      // TODO add proper exception handling here later on
      error = e;
    } on Exception catch (e) {
      // Unseen errors here
      error = e;
    }

    isLoading = false;
    notifyListeners();
  }

  Future<void> loadByName({String recipeName = ""}) async {
    recipeName = recipeName.trim();

    isLoading = true;
    error = null;
    notifyListeners();

    try {
      recipes = await _service.fetchByName(recipeName);
    } on HttpException catch (e) {
      error = e;
    } on Exception catch (e) {
      // Unseen errors here
      error = e;
    }

    isLoading = false;
    notifyListeners();
  }
}
