import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:whatsfordinner/data/models/recipe.dart';
import 'package:whatsfordinner/exceptions/db_exceptions.dart';
import 'package:whatsfordinner/main.dart';
import 'package:whatsfordinner/services/image_services.dart';
import 'package:whatsfordinner/services/local_services.dart';
import 'package:whatsfordinner/utils/result.dart';

class RecipeFormViewmodel extends ChangeNotifier {
  final LocalServices _localServices = getIt<LocalServices>();
  final ImageServices _imageServices = getIt<ImageServices>();
  bool isLoading;
  Exception? error;
  PlatformFile? recipeImage;
  String? existingImageUrl;

  RecipeFormViewmodel({
    this.isLoading = false,
    this.error,
    this.existingImageUrl,
    this.recipeImage,
  });

  // TODO make Result object be only used in the services
  Future<Result<String>> saveRecipe({
    required String name,
    String? description,
    String? instructions,
  }) async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      await _localServices.isNameAvailable(name, hurl: true);

      String? relativePath;

      if (recipeImage != null) {
        relativePath = await _imageServices.saveImage(recipeImage!);
      }

      await _localServices.addRecipe(
        name: name,
        description: description,
        instructions: instructions,
        imageUri: (relativePath != null) ? relativePath : null,
      );
      return Success(value: "Added in recipe \"$name\".");
    } on RecipeNameAlreadyUsed catch (_) {
      return Failure(value: "Recipe name: \"$name\" already in use.");
    } on Exception catch (exception) {
      error = exception;
      Failure(value: "Could not add recipe. Error occured: $exception");
    } finally {
      isLoading = false;
      notifyListeners();
    }
    return Failure(
      value: "Could not add recipe. An Unkown error was not handled",
    );
  }

  Future<Result<String>> selectRecipeImage() async {
    try {
      recipeImage = await _imageServices.pickImage();
    } on Exception catch (exception) {
      print("Exception: $exception");
      return Failure(value: "Failed to pick an image");
    } finally {
      notifyListeners();
    }

    if (recipeImage == null) {
      return Failure(value: "No image selected");
    }

    return Success(value: "Selected image ${recipeImage!.name}");
  }

  Future<Recipe> loadRecipe(int id) async {
    return _localServices.fetchRecipe(id);
  }

  Future<void> updateRecipe(RecipeDto recipe) async {
    print(recipe.name);
    await _localServices.updateRecipe(recipe.toRecipe());
  }

  void clearSelectedImage() {
    try {
      recipeImage = null;
    } on Exception catch (exception) {
      // TODO change this to proper error handling later one
      print("Exception thrown when clearing selected image: $exception");
    } finally {
      notifyListeners();
    }
  }
}
