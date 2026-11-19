import 'package:flutter/material.dart';
import 'package:whatsfordinner/exceptions/db_exceptions.dart';
import 'package:whatsfordinner/services/local_services.dart';
import 'package:whatsfordinner/utils/result.dart';

class AddRecipeViewmodel extends ChangeNotifier {
  final LocalServices _localServices = LocalServices();
  bool isLoading;
  Exception? error;

  AddRecipeViewmodel({this.isLoading = false, this.error});

  Future<Result<String>> addRecipe({
    required String name,
    String? description,
    String? instructions,
  }) async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      await _localServices.addRecipe(
        name: name,
        description: description,
        instructions: instructions,
      );
      return Success("Added in recipe \"$name\".");
    } on RecipeNameAlreadyUsed catch (_) {
      return Failure("Recipe name: \"$name\" already in use.");
    } on Exception catch (exception) {
      error = exception;
    } finally {
      isLoading = false;
      notifyListeners();
    }
    return Failure("Could not add recipe");
  }
}
