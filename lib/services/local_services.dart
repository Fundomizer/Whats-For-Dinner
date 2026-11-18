import 'package:drift/drift.dart';
import 'package:whatsfordinner/data/database/app_database.dart';
import 'package:whatsfordinner/data/models/recipe.dart' as models;
import 'package:whatsfordinner/main.dart';

class LocalServices {
  final AppDatabase _appDatabase = getIt<AppDatabase>();

  LocalServices();

  Future<int> addRecipe({
    required String name,
    String? description,
    String? instructions,
  }) async {
    return await _appDatabase
        .into(_appDatabase.recipes)
        .insert(
          RecipesCompanion.insert(
            name: name,
            description: Value(description),
            instruction: Value(instructions),
          ),
        );
  }

  Future<List<models.RecipePreview>> fetchRecipes() async {
    List<Recipe> recipes = await _appDatabase
        .select(_appDatabase.recipes)
        .get();
    List<models.RecipePreview> recipePreview = [];
    for (Recipe recipe in recipes) {
      recipePreview.add(models.RecipePreview(id: recipe.id, name: recipe.name));
    }
    return recipePreview;
  }
}
