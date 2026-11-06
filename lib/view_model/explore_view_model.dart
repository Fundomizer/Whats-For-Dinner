import 'dart:io';

import 'package:flutter/material.dart';
import 'package:whatsfordinner/models/dish.dart';
import 'package:whatsfordinner/services/online_dish.dart';

class DishViewModel extends ChangeNotifier {
  List<DishPreview> dishes = [];
  Dish dish = Dish(dishId: 0, name: '');
  Exception? error;
  bool isLoading;
  late final MealDBService _service = MealDBService();

  DishViewModel({this.error, this.isLoading = false}) {
    loadDishByCountry();
  }
  Future<void> loadDishById(int dishId) async {
    try {
      dish = await _service.fetchById(dishId.toString());
      print("Fetched dish: $dish");
    } on HttpException catch (e) {
      // TODO add proper exception handling here later on
      error = e;
    }
  }

  Future<void> loadDishByCountry({Country area = Country.philippines}) async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      dishes = await _service.fetchByArea(area);
    } on HttpException catch (e) {
      // TODO add proper exception handling here later on
      error = e;
    }

    isLoading = false;
    notifyListeners();
  }

  Future<void> loadDishByName({String dishName = ""}) async {
    dishName = dishName.trim();

    isLoading = true;
    error = null;
    notifyListeners();

    try {
      dishes = await _service.fetchByName(dishName);
    } on HttpException catch (e) {
      error = e;
    }

    isLoading = false;
    notifyListeners();
  }
}
