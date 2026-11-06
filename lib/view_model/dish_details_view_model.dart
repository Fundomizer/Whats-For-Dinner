import 'dart:io';

import 'package:flutter/material.dart';
import 'package:whatsfordinner/models/dish.dart';
import 'package:whatsfordinner/services/online_dish.dart';

class DishDetailsViewModel extends ChangeNotifier {
  Exception? error;
  bool isLoading;
  late final MealDBService _service = MealDBService();
  Dish? dish;
  int dishId;

  DishDetailsViewModel({
    this.error,
    this.isLoading = false,
    required this.dishId,
  }) {
    loadDish(dishId);
  }

  Future<void> loadDish(int dishId) async {
    isLoading = true;
    error = null;
    notifyListeners();
    try {
      dish = await _service.fetchById(dishId);
    } on HttpException catch (e) {
      // TODO add proper exception handling here later on
      error = e;
    } on HandshakeException catch (e) {
      error = e;
    } on Exception catch (e) {
      // Unseen errors here
      error = e;
    }
    isLoading = false;
    notifyListeners();
  }
}
