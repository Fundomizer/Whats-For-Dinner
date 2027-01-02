import 'dart:io';

import 'package:flutter/material.dart';
import 'package:whatsfordinner/data/models/recipe.dart';
import 'package:whatsfordinner/data/models/tag.dart';
import 'package:whatsfordinner/main.dart';
import 'package:whatsfordinner/services/image_services.dart';
import 'package:whatsfordinner/services/local_services.dart';

class CookbookViewmodel extends ChangeNotifier {
  String? errorMessage;
  bool isLoading;
  ValueNotifier<bool> listView = ValueNotifier(true);
  final LocalServices _services = getIt<LocalServices>();
  final ImageServices _imageServices = getIt<ImageServices>();

  String searchQuery = '';
  List<Tag> chosenFilters = [];

  CookbookViewmodel({this.errorMessage, this.isLoading = false});

  Stream<List<RecipePreview>> get recipes {
    final recipes = _services.fetchRecipes();

    return recipes.map((list) {
      return list.where((recipe) {
        final matchesSearch =
            searchQuery.isEmpty ||
            recipe.name.toLowerCase().contains(searchQuery.toLowerCase());

        final matchesTags =
            chosenFilters.isEmpty ||
            chosenFilters.every((filter) => recipe.tags!.contains(filter));

        return matchesSearch && matchesTags;
      }).toList();
    });
  }

  Stream<List<Tag>> get availableTags => _services.fetchTags();

  Future<bool> deleteRecipe(int id) async {
    isLoading = true;
    errorMessage = null;

    try {
      // Delete image related to recipe first
      Recipe recipe = await _services.fetchRecipe(id);

      if (recipe.imageUri != null) {
        File file = await _imageServices.getImageFile(recipe.imageUri!);
        _imageServices.deleteImage(file.path);
      }

      // Delete the recipe itself
      await _services.deleteRecipe(id);

      return true;
    } on Exception catch (e) {
      errorMessage = "Unhandled error: $e";
    } finally {
      isLoading = false;
    }

    return false;
  }

  void loadChosenFilters(List<Tag> chosen) {
    chosenFilters = chosen;
    notifyListeners();
  }

  void setView(Set<bool> view) {
    listView.value = view.first;
  }

  void removeFilter(Tag tag) {
    chosenFilters.remove(tag);
    notifyListeners();
  }

  void clearFilters() {
    chosenFilters.clear();
    notifyListeners();
  }
}
