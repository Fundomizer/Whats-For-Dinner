import 'package:whatsfordinner/data/models/tag.dart';
import 'package:whatsfordinner/enums/recipe_tags.dart';

class Recipe {
  int id;
  String name;
  String? description;
  String? instruction;
  String? imageUri;
  List<Tag>? tags;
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
    this.tags,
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

  static Recipe fromMap(Map<String, dynamic> map) {
    return Recipe(
      id: map['id'],
      name: map['name'],
      area: map['area'],
      description: map['description'],
      instruction: map['instruction'],
      categories: map['categories'],
      imageUri: map['imageUri'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'instruction': instruction,
      'imageUri': imageUri,
      'area': area,
      'categories': categories,
    };
  }

  RecipeDto toRecpeDto() {
    return RecipeDto(
      id: id,
      name: name,
      description: description,
      instruction: instruction,
      tags: tags,
      imageUri: imageUri,
    );
  }

  @override
  String toString() =>
      "Recipe(id: $id, name: $name, description: $description, instruction: $instruction, imageUri: $imageUri, area: $area, categories: $categories)";
}

/// Data transfer object version of `Recipe`
class RecipeDto {
  int? id;
  String? name;
  String? description;
  String? instruction;
  String? imageUri;
  Country? area;
  RecipeCategories? categories;
  List<Tag>? tags;
  RecipeDto({
    this.id,
    this.name,
    this.description,
    this.instruction,
    this.imageUri,
    this.area,
    this.categories,
    this.tags,
  });

  /// Converts the Dto object into a Recipe object.
  /// If the ID is null defaults the ID to 0 instead,
  /// If the string properties are null defaults to an empty string `""`
  /// TODO implement Country and Categories properties later on.
  Recipe toRecipe() {
    return Recipe(
      id: id ?? 0,
      name: name ?? "",
      description: description ?? "",
      instruction: instruction ?? "",
      imageUri: imageUri ?? "",
      tags: tags ?? [],
    );
  }

  @override
  String toString() =>
      "RecipeDto(id: $id, name: $name, description: $description, instruction: $instruction, imageUri: $imageUri, area: $area, categories: $categories)";
}

/// Lightweight copy of the Recipe object.
/// This will be used for displaying the list
/// of recipe items when browsing for a recipe
class RecipePreview {
  int id;
  String name;
  String? imageUri;
  List<Tag>? tags;

  RecipePreview({
    required this.id,
    required this.name,
    this.imageUri,
    this.tags,
  });

  static RecipePreview fromJson(Map<String, dynamic> json) {
    return RecipePreview(
      id: int.parse(json["idMeal"]),
      name: json["strMeal"],
      imageUri: json["strMealThumb"],
    );
  }

  @override
  String toString() =>
      "RecipePreview(id: $id, name: $name, imageUri: $imageUri)";
}
