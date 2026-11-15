import 'package:whatsfordinner/enums/recipe_tags.dart';

class Recipe {
  int id;
  String name;
  String? description; // TODO this will be for the personal recipes listed down
  String? instruction;
  String? imageUri;
  Country? area;
  RecipeCategories? categories;
  Recipe({
    required this.id,
    required this.name,
    this.description,
    this.instruction,
    this.imageUri,
    this.area,
    this.categories,
  });

  static Recipe fromJson(Map<String, dynamic> json) {
    return Recipe(
      id: int.parse(json["idMeal"]),
      name: json["strMeal"],
      // TODO add in description here later on, or adjust the data model
      instruction: json["strInstructions"],
      imageUri: json["strMealThumb"],
      area: Country.fromString(json["strArea"]),
      categories: RecipeCategories.fromString(json["strCategory"]),
    );
  }
}

/// Lightweight copy of the Recipe object.
/// This will be used for displaying the list
/// of recipe items when browsing for a recipe
class RecipePreview {
  int id;
  String name;
  String? imageUri;

  RecipePreview({required this.id, required this.name, this.imageUri});

  static RecipePreview fromJson(Map<String, dynamic> json) {
    return RecipePreview(
      id: int.parse(json["idMeal"]),
      name: json["strMeal"],
      imageUri: json["strMealThumb"],
    );
  }
}

class Ingredient {
  String name;
  int amount;
  String type;

  Ingredient({required this.name, required this.amount, required this.type});
}
