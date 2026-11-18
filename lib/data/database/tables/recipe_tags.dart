import 'package:drift/drift.dart';
import 'package:whatsfordinner/data/database/tables/recipes.dart';
import 'package:whatsfordinner/data/database/tables/tags.dart';

class RecipeTags extends Table {
  IntColumn get recipeId =>
      integer().references(Recipes, #id, onDelete: KeyAction.cascade)();

  IntColumn get tagId =>
      integer().references(Tags, #id, onDelete: KeyAction.cascade)();

  @override
  Set<Column> get primaryKey => {recipeId, tagId};
}
