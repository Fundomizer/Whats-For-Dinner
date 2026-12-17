import 'package:drift/drift.dart';
import 'package:drift/isolate.dart';
import 'package:drift/native.dart';
import 'package:whatsfordinner/data/database/app_database.dart' as db;
import 'package:whatsfordinner/data/models/recipe.dart';
import 'package:whatsfordinner/data/models/tag.dart';
import 'package:whatsfordinner/enums/recipe_tags.dart';
import 'package:whatsfordinner/exceptions/db_exceptions.dart';
import 'package:whatsfordinner/main.dart';

class LocalServices {
  final db.AppDatabase _appDatabase = getIt<db.AppDatabase>();

  LocalServices();

  /// Adds a new recipe to the database.
  /// Returns the ID of the new recipe
  Future<int> addRecipe({
    required String name,
    String? description,
    String? instructions,
    String? imageUri,
    List<Tag>? tags,
  }) async {
    try {
      final recipeId = await _appDatabase
          .into(_appDatabase.recipes)
          .insert(
            db.RecipesCompanion.insert(
              name: name,
              description: Value.absentIfNull(description),
              instruction: Value.absentIfNull(instructions),
              imageUrl: Value.absentIfNull(imageUri),
            ),
          );

      if (tags != null && tags.isNotEmpty) {
        await _appDatabase.batch((batch) {
          batch.insertAll(
            _appDatabase.recipeTags,
            tags.map((tag) {
              return db.RecipeTagsCompanion.insert(
                recipeId: recipeId,
                tagId: tag.id,
              );
            }),
          );
        });
      }

      return recipeId;
    } on DriftRemoteException catch (exception) {
      final cause = exception.remoteCause;

      if (cause is SqliteException && cause.extendedResultCode == 2067) {
        throw RecipeNameAlreadyUsed("Recipe name \"$name\" already in use");
      }

      rethrow;
    }
  }

  Stream<List<RecipePreview>> fetchRecipes() {
    return _appDatabase.select(_appDatabase.recipes).watch().asyncMap((
      recipes,
    ) async {
      final previews = await Future.wait(
        recipes.map((recipe) async {
          final tags = await _fetchRecipeTags(recipe.id);

          return RecipePreview(
            id: recipe.id,
            name: recipe.name,
            imageUri: recipe.imageUrl,
            tags: tags,
          );
        }),
      );

      return previews;
    });
  }

  Future<Recipe> fetchRecipe(int id) async {
    try {
      db.Recipe? recipe = await (_appDatabase.select(
        _appDatabase.recipes,
      )..where((tbl) => tbl.id.equals(id))).getSingleOrNull();

      if (recipe == null) {
        throw RecipeDoesNotExist(id);
      }

      // Get tags then convert into a list of tags
      final tagQuery = _appDatabase.select(_appDatabase.tags).join([
        innerJoin(
          _appDatabase.recipeTags,
          _appDatabase.recipeTags.tagId.equalsExp(_appDatabase.tags.id),
        ),
      ]);

      tagQuery.where(_appDatabase.recipeTags.recipeId.equals(id));

      final tagRows = await tagQuery.get();

      final tags = tagRows.map((row) {
        final tag = row.readTable(_appDatabase.tags);

        return Tag(
          id: tag.id,
          name: tag.name,
          type: TagTypes.fromString(tag.tagType)!,
        );
      }).toList();

      return Recipe(
        id: recipe.id,
        name: recipe.name,
        description: recipe.description,
        instruction: recipe.instruction,
        imageUri: recipe.imageUrl,
        tags: tags,
      );
    } on Exception catch (e) {
      throw Exception(e);
    }
  }

  Future<void> deleteRecipe(int id) async {
    await _appDatabase.transaction(() async {
      await (_appDatabase.delete(
        _appDatabase.recipeTags,
      )..where((tbl) => tbl.recipeId.equals(id))).go();

      await (_appDatabase.delete(
        _appDatabase.recipes,
      )..where((tbl) => tbl.id.equals(id))).go();
    });
  }

  Future<int> updateRecipe(Recipe updatedRecipe) async {
    try {
      int rowsAffected =
          await (_appDatabase.update(
            _appDatabase.recipes,
          )..where((table) => table.id.equals(updatedRecipe.id))).write(
            db.RecipesCompanion(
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

  Stream<List<Tag>> fetchTags() {
    return _appDatabase.select(_appDatabase.tags).watch().map((tags) {
      return tags.map((tag) {
        return Tag(
          id: tag.id,
          name: tag.name,
          type: TagTypes.fromString(tag.tagType)!,
        );
      }).toList();
    });
  }

  Future<List<Tag>> _fetchRecipeTags(int id) async {
    // Get tags then convert into a list of tags
    final tagQuery = _appDatabase.select(_appDatabase.tags).join([
      innerJoin(
        _appDatabase.recipeTags,
        _appDatabase.recipeTags.tagId.equalsExp(_appDatabase.tags.id),
      ),
    ]);

    tagQuery.where(_appDatabase.recipeTags.recipeId.equals(id));

    final tagRows = await tagQuery.get();

    final tags = tagRows.map((row) {
      final tag = row.readTable(_appDatabase.tags);

      return Tag(
        id: tag.id,
        name: tag.name,
        type: TagTypes.fromString(tag.tagType)!,
      );
    }).toList();

    return tags;
  }
}
