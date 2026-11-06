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

  Future<void> loadDishByCountry({Country area = Country.philippines}) async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      dishes = await _service.fetchByArea(area);
    } on HttpException catch (e) {
      // TODO add proper exception handling here later on
      error = e;
    } on Exception catch (e) {
      // Unseen errors here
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
    } on Exception catch (e) {
      // Unseen errors here
      error = e;
    }

    isLoading = false;
    notifyListeners();
  }
}
