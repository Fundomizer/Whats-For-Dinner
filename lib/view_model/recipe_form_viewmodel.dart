import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:whatsfordinner/data/models/recipe.dart';
import 'package:whatsfordinner/exceptions/db_exceptions.dart';
import 'package:whatsfordinner/main.dart';
import 'package:whatsfordinner/services/image_services.dart';
import 'package:whatsfordinner/services/local_services.dart';

class RecipeFormViewmodel extends ChangeNotifier {
  final LocalServices _localServices = getIt<LocalServices>();
  final ImageServices _imageServices = getIt<ImageServices>();
  bool isLoading;
  String? errorMessage;
  Recipe? existingRecipe;
  PlatformFile? recipeImage;
  String? existingImageUrl;

  RecipeFormViewmodel({
    this.isLoading = false,
    this.existingImageUrl,
    this.recipeImage,
    this.existingRecipe,
    this.errorMessage,
  });

  // TODO make Result object be only used in the services
  Future<bool> saveRecipe({
    required String name,
    String? description,
    String? instructions,
  }) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      String? relativePath;

      if (recipeImage != null) {
        relativePath = await _imageServices.saveImage(recipeImage!);
      }

      await _localServices.addRecipe(
        name: name,
        description: description,
        instructions: instructions,
        imageUri: relativePath,
      );

      return true;
    } on RecipeNameAlreadyUsed catch (_) {
      errorMessage = "Recipe name: \"$name\" already in use.";
    } on Exception catch (exception) {
      errorMessage = "Could not add recipe. Error occured: $exception";
    } finally {
      isLoading = false;
      notifyListeners();
    }

    return false;
  }

  Future<bool> selectRecipeImage() async {
    errorMessage = null;

    try {
      recipeImage = await _imageServices.pickImage();
      return true;
    } on Exception catch (e) {
      errorMessage = "Failed to pick an image: $e";
    } finally {
      notifyListeners();
    }

    if (recipeImage == null) {
      errorMessage = "No image selected";
    }

    return false;
  }

  Future<bool> loadRecipe(int id) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      existingRecipe = await _localServices.fetchRecipe(id);
      return true;
    } on RecipeDoesNotExist catch (_) {
      errorMessage = "Could not load the recipe. It does not exist.";
    } on Exception catch (e) {
      errorMessage = "Unexpected error has occured: $e";
    } finally {
      isLoading = false;
      notifyListeners();
    }

    errorMessage = "Loading failed :(";
    return false;
  }

  Future<bool> updateRecipe(RecipeDto recipe) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      await _localServices.updateRecipe(recipe.toRecipe());
      return true;
    } on RecipeNameAlreadyUsed catch (_) {
      errorMessage = "Recipe name '${recipe.name}' already used";
    } on RecipeDoesNotExist catch (_) {
      errorMessage = "Could not update recipe";
    } on Exception catch (e) {
      errorMessage = "Could not update the recipe: $e";
    } finally {
      isLoading = false;
      notifyListeners();
    }
    return false;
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
