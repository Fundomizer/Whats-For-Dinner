import 'dart:io';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:whatsfordinner/models/dish.dart';

/// Uses [MealDb](https://www.themealdb.com/documentation#) endpoints.
class MealDBService {
  final String _defaultBaseUri = "https://www.themealdb.com/api/json/v1/1/";
  String? baseUri;

  MealDBService({this.baseUri}) {
    baseUri ??= _defaultBaseUri;
  }

  /// Fetches one dish based on the ID
  /// TODO needs fixing
  Future<dynamic> fetchById(String id) async {
    final uri = Uri.parse("${baseUri}lookup.php?i=$id");
    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw HttpException("HTTP error: ${response.body}");
    }
    final data = json.decode(response.body) as Map<String, dynamic>;
    final object = data["meals"][0];
    final dish = Dish.fromJson(object);
    return dish;
  }

  /// Fetches a list of dish/meals based on the country
  Future<List<DishPreview>> fetchByArea(Country area) async {
    final url = Uri.parse("$baseUri/filter.php?a=${area.country}");
    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw HttpException("HTTP error: ${response.body}");
    }

    final Map<String, dynamic> data =
        json.decode(response.body) as Map<String, dynamic>;
    final List<dynamic> meals = data["meals"] as List<dynamic>;
    final dishes = meals.map((meal) {
      return DishPreview.fromJson(meal as Map<String, dynamic>);
    }).toList();

    return dishes;
  }

  Future<List<DishPreview>> fetchByName(String dishName) async {
    final url = Uri.parse("$baseUri/search.php?s=$dishName");
    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw HttpException("HTTP error: ${response.body}");
    }

    final Map<String, dynamic> data =
        json.decode(response.body) as Map<String, dynamic>;

    late dynamic dishes;
    if (data["meals"] == null) {
      return dishes = List<DishPreview>.empty();
    }

    final List<dynamic> meals = data["meals"] as List<dynamic>;
    dishes = meals.map((meal) {
      return DishPreview.fromJson(meal as Map<String, dynamic>);
    }).toList();

    return dishes;
  }
}
