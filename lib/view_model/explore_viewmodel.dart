import 'dart:io';

import 'package:flutter/material.dart';
import 'package:whatsfordinner/data/models/recipe.dart';
import 'package:whatsfordinner/main.dart';
import 'package:whatsfordinner/services/online_recipes.dart';
import 'package:whatsfordinner/enums/recipe_tags.dart';

class RecipeViewModel extends ChangeNotifier {
  List<RecipePreview> recipes = [];
  String? errorMessage;
  bool isLoading;
  ValueNotifier<bool> listView = ValueNotifier(true);
  String searchQuery = '';

  final MealDBService _service = getIt<MealDBService>();

  RecipeViewModel({this.isLoading = false, this.errorMessage}) {
    loadByCountry();
  }

  Future<bool> loadByCountry({Country area = Country.philippines}) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      recipes = await _service.fetchByArea(area);

      // Still successful if there are no recipes fetched
      // Only failure if it hits an exception or error
      return true;
    } on HttpException catch (_) {
      errorMessage =
          "Can't fetch recipe. Please check your internet connection.";
    } on Exception catch (e) {
      // Unseen errors here
      errorMessage = "Unhandled error: $e";
    } finally {
      isLoading = false;
      notifyListeners();
    }

    return false;
  }

  Future<void> loadByName({String recipeName = ""}) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      recipeName = (recipeName.trim().isEmpty)
          ? searchQuery.trim()
          : recipeName.trim();
      recipes = await _service.fetchByName(recipeName);
    } on HttpException catch (_) {
      errorMessage =
          "Can't fetch recipe. Please check your internet connection.";
    } on Exception catch (e) {
      // Unseen errors here
      errorMessage = "Unhandled error: $e";
    }

    isLoading = false;
    notifyListeners();
  }

  void setView(Set<bool> view) {
    listView.value = view.first;
  }
}
