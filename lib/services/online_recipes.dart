import 'dart:io';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:whatsfordinner/data/models/recipe.dart';
import 'package:whatsfordinner/enums/recipe_tags.dart';

/// Uses [MealDb](https://www.themealdb.com/documentation#) endpoints.
class MealDBService {
  final String _defaultBaseUri = "https://www.themealdb.com/api/json/v1/1/";
  String? baseUri;

  MealDBService({this.baseUri}) {
    baseUri ??= _defaultBaseUri;
  }

  /// Fetches one recipe based on the ID
  /// TODO needs fixing
  Future<dynamic> fetchById(int id) async {
    final uri = Uri.parse("${baseUri}lookup.php?i=$id");
    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw HttpException("HTTP error: ${response.body}");
    }
    final data = json.decode(response.body) as Map<String, dynamic>;
    final object = data["meals"][0];
    final recipe = Recipe.fromJson(object);
    return recipe;
  }

  /// Fetches a list of recipes/meals based on the country
  Future<List<RecipePreview>> fetchByArea(Country area) async {
    final url = Uri.parse("$baseUri/filter.php?a=${area.country}");
    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw HttpException("HTTP error: ${response.body}");
    }

    final Map<String, dynamic> data =
        json.decode(response.body) as Map<String, dynamic>;
    final List<dynamic> meals = data["meals"] as List<dynamic>;
    final recipes = meals.map((meal) {
      return RecipePreview.fromJson(meal as Map<String, dynamic>);
    }).toList();

    return recipes;
  }

  Future<List<RecipePreview>> fetchByName(String recipeName) async {
    final url = Uri.parse("$baseUri/search.php?s=$recipeName");
    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw HttpException("HTTP error: ${response.body}");
    }

    final Map<String, dynamic> data =
        json.decode(response.body) as Map<String, dynamic>;

    late dynamic recipes;
    if (data["meals"] == null) {
      return recipes = List<RecipePreview>.empty();
    }

    final List<dynamic> meals = data["meals"] as List<dynamic>;
    recipes = meals.map((meal) {
      return RecipePreview.fromJson(meal as Map<String, dynamic>);
    }).toList();

    return recipes;
  }
}
