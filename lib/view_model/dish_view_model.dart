import 'dart:io';

import 'package:flutter/material.dart';
import 'package:whatsfordinner/models/dish.dart';
import 'package:whatsfordinner/services/online_dish.dart';

class DishViewModel extends ChangeNotifier {
  List<DishPreview> dishes = [];
  Exception? error;
  bool isLoading;
  late MealDBService service = MealDBService();

  DishViewModel({this.error, this.isLoading = false}) {
    loadDishByCountry();
  }

  Future<void> loadDishByCountry({Country area = Country.philippines}) async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      dishes = await service.fetchMealDbDishes(area);
    } on HttpException catch (e) {
      // TODO add proper exception handling here later on
      error = e;
    }

    isLoading = false;
    notifyListeners();
  }
}
