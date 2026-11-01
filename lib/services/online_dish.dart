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
  Future<dynamic> fetchMealDbDish(String id) async {
    final uri = Uri.parse("${baseUri}lookup.php?i=$id");

    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw HttpException("HTTP error: ${response.body}");
    }

    final data = json.decode(response.body) as Map<String, dynamic>;

    final Dish object = Dish.fromJson(data["meal"[0]]);

    return object;
  }

  /// Fetches dishes based on the country, defaults to Philippine dishes.

  Future<List<Dish>> fetchMealDbDishes(Country area) async {
    final uri = Uri.parse("${baseUri}/filter.php?a=${area.country}");
    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw HttpException("HTTP error: ${response.body}");
    }
    
    final data = json.decode(response.body) as Map<String, dynamic>;
    final meals = data["meals"] as List<dynamic>;
    final dishes = meals.map((meal) {
      return Dish.fromJson(meal as Map<String, dynamic>);
    }).toList();

    return dishes;
  }
}
