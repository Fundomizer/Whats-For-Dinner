import 'package:whatsfordinner/data/models/tag.dart';
import 'package:whatsfordinner/enums/recipe_tags.dart';

class Recipe {
  /// The unique ID of the Recipe
  int id;
  String name;
  String? description;
  String? instruction;
  String? imageUri;
  List<Tag>? tags;
  Recipe({
    required this.id,
    required this.name,
    this.description,
    this.instruction,
    this.imageUri,
    this.tags,
  });

  static Recipe fromMealDbJson(Map<String, dynamic> json) {
    return Recipe(
      id: int.parse(json["idMeal"]),
      name: json["strMeal"],
      instruction: json["strInstructions"],
      imageUri: json["strMealThumb"],
      tags: [
        // Parse country and category into tags of the application
        // It having an ID of zero means its from an online source
        if (json["strArea"] != null)
          Tag(
            id: 0,
            name: json["strArea"],
            type: TagTypes.online,
          ), // TODO I think this should use Country tag type instead
        if (json["strCategory"] != null)
          Tag(id: 0, name: json["strCategory"], type: TagTypes.online),
      ],
    );
  }

  static Recipe fromMap(Map<String, dynamic> map) {
    return Recipe(
      id: map['id'],
      name: map['name'],
      description: map['description'],
      instruction: map['instruction'],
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
      "Recipe(id: $id, name: $name, description: $description, instruction: $instruction, imageUri: $imageUri)";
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

  static RecipePreview fromMealDbJson(Map<String, dynamic> json) {
    print("JSON object $json");

    return RecipePreview(
      id: int.parse(json["idMeal"]),
      name: json["strMeal"],
      imageUri: json["strMealThumb"],
      tags: [
        if (json["strArea"] != null)
          Tag(id: 0, name: json["strArea"], type: TagTypes.online),
        if (json["strCategory"] != null)
          Tag(id: 0, name: json["strCategory"], type: TagTypes.online),
      ],
    );
  }

  @override
  String toString() =>
      "RecipePreview(id: $id, name: $name, imageUri: $imageUri)";
}
