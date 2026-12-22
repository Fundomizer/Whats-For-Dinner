import 'package:flutter/material.dart';
import 'package:whatsfordinner/data/models/recipe.dart';
import 'package:whatsfordinner/data/models/tag.dart';
import 'package:whatsfordinner/main.dart';
import 'package:whatsfordinner/services/local_services.dart';

class RouletteViewmodel extends ChangeNotifier {
  final LocalServices _services = getIt<LocalServices>();
  List<Tag> chosenFilters = [];

  Stream<List<RecipePreview>> get recipes {
    final recipes = _services.fetchRecipes();

    return recipes.map((list) {
      return list.where((recipe) {
        final matchesTags =
            chosenFilters.isEmpty ||
            chosenFilters.every((filter) => recipe.tags!.contains(filter));

        return matchesTags;
      }).toList();
    });
  }

  Stream<List<Tag>> get availableTags => _services.fetchTags();

  void loadChosenFilters(List<Tag> chosen) {
    chosenFilters = chosen;
    notifyListeners();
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
