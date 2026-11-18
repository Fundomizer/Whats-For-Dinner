import 'package:flutter/material.dart';
import 'package:whatsfordinner/services/local_services.dart';

class AddRecipeViewmodel extends ChangeNotifier {
  LocalServices _localServices = LocalServices();
  bool isLoading;
  Exception? error;

  AddRecipeViewmodel({this.isLoading = false, this.error});

  Future<int?> addRecipe({
    required String name,
    String? description,
    String? instructions,
  }) async {
    isLoading = true;
    error = null;

    try {
      final int id = await _localServices.addRecipe(
        name: name,
        description: description,
        instructions: instructions,
      );
      return id;
    } on Exception catch (exception) {
      error = exception;
    } finally {
      isLoading = false;
    }
    return null;
  }
}
