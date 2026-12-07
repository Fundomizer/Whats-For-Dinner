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
    late final int query;

    try {
      query = await _appDatabase
          .into(_appDatabase.recipes)
          .insert(
            RecipesCompanion.insert(
              name: name,
              description: Value(description),
              instruction: Value(instructions),
              imageUrl: Value(imageUri),
            ),
          );
    } on DriftRemoteException catch (exception) {
      final cause = exception.remoteCause;

      if (cause is SqliteException && cause.extendedResultCode == 2067) {
        throw RecipeNameAlreadyUsed("Recipe name \"$name\" already in use");
      }
    }

    return query;
  }

  /// Checks whether the recipe name is already taken or not,
  /// returns true if it is not.
  Future<bool> isNameAvailable(
    String name, {

    /// Indicates whether to throw `RecipeNameAlreadyUsed`
    /// instead of a boolean value. Defaults to false.
    /// Dev note: Used "hurl" because it is synonymouse to "throw"
    bool hurl = false,
  }) async {
    final recipe =
        await (_appDatabase.select(_appDatabase.recipes)..where(
              (tbl) => tbl.name.equals(name),
            )) // Funny ass double dot notation
            .getSingleOrNull();

    if (hurl && recipe != null) {
      throw RecipeNameAlreadyUsed("Recipe name \"$name\" already in use");
    }

    return recipe == null;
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
    Recipe recipe = await (_appDatabase.select(
      _appDatabase.recipes,
    )..where((tbl) => tbl.id.equals(id))).getSingle();

    return models.Recipe(
      id: recipe.id,
      name: recipe.name,
      description: recipe.description,
      instruction: recipe.instruction,
      imageUri: recipe.imageUrl,
    );
  }

  Future<void> deleteRecipe(int id) async {
    await (_appDatabase.delete(
      _appDatabase.recipes,
    )..where((tbl) => tbl.id.equals(id))).go();
  }

  Future<void> updateRecipe(models.Recipe updatedRecipe) async {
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

    print("Affected rows by update: $rowsAffected");
  }
}
