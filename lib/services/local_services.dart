import 'package:drift/drift.dart';
import 'package:drift/isolate.dart';
import 'package:drift/native.dart';
import 'package:whatsfordinner/data/database/app_database.dart';
import 'package:whatsfordinner/data/models/recipe.dart' as models;
import 'package:whatsfordinner/exceptions/db_exceptions.dart';
import 'package:whatsfordinner/main.dart';

class LocalServices {
  final AppDatabase _appDatabase = getIt<AppDatabase>();

  LocalServices();

  /// Adds a new recipe to the database
  Future<int> addRecipe({
    required String name,
    String? description,
    String? instructions,
    String? imageUri,
  }) async {
    try {
      return await _appDatabase
          .into(_appDatabase.recipes)
          .insert(
            RecipesCompanion.insert(
              name: name,
              description: Value.absentIfNull(description),
              instruction: Value.absentIfNull(instructions),
              imageUrl: Value.absentIfNull(imageUri),
            ),
          );
    } on DriftRemoteException catch (exception) {
      final cause = exception.remoteCause;

      if (cause is SqliteException && cause.extendedResultCode == 2067) {
        throw RecipeNameAlreadyUsed("Recipe name \"$name\" already in use");
      }

      rethrow;
    }
  }

  Stream<List<models.RecipePreview>> fetchRecipes() {
    return _appDatabase.select(_appDatabase.recipes).watch().map((recipes) {
      return recipes.map((recipe) {
        return models.RecipePreview(
          id: recipe.id,
          name: recipe.name,
          imageUri: recipe.imageUrl,
        );
      }).toList();
    });
  }

  Future<models.Recipe> fetchRecipe(int id) async {
    try {
      Recipe? recipe = await (_appDatabase.select(
        _appDatabase.recipes,
      )..where((tbl) => tbl.id.equals(id))).getSingleOrNull();

      if (recipe == null) {
        throw RecipeDoesNotExist(id);
      }

      return models.Recipe(
        id: recipe.id,
        name: recipe.name,
        description: recipe.description,
        instruction: recipe.instruction,
        imageUri: recipe.imageUrl,
      );
    } on Exception catch (e) {
      throw Exception("Unexpected exception: $e");
    }
  }

  Future<int> deleteRecipe(int id) async {
    try {
      // Note: Deletion of the image will be handled by the viewmodel
      final rowsAffected = await (_appDatabase.delete(
        _appDatabase.recipes,
      )..where((tbl) => tbl.id.equals(id))).go();

      if (rowsAffected != 1) {
        throw RecipeDoesNotExist(id);
      }

      return rowsAffected;
    } on Exception catch (e) {
      return throw Exception("Unexpected exception: $e");
    }
  }

  Future<int> updateRecipe(models.Recipe updatedRecipe) async {
    try {
      int rowsAffected =
          await (_appDatabase.update(
            _appDatabase.recipes,
          )..where((table) => table.id.equals(updatedRecipe.id))).write(
            RecipesCompanion(
              name: Value(updatedRecipe.name),
              description: Value.absentIfNull(updatedRecipe.description),
              instruction: Value.absentIfNull(updatedRecipe.instruction),
              imageUrl: Value.absentIfNull(updatedRecipe.imageUri),
            ),
          );

      if (rowsAffected != 1) {
        throw RecipeDoesNotExist(updatedRecipe.id);
      }

      return rowsAffected;
    } on Exception catch (e) {
      throw Exception("Unexpected exception: $e");
    }
  }
}
