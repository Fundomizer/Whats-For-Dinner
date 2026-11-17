import 'package:drift/drift.dart';
import 'package:whatsfordinner/data/database/tables/recipes_table.dart';
import 'package:whatsfordinner/data/database/tables/tags_table.dart';

class RecipeTagsTable extends Table {
  IntColumn get recipeId =>
      integer().references(RecipesTable, #id, onDelete: KeyAction.cascade)();

  IntColumn get tagId =>
      integer().references(TagsTable, #id, onDelete: KeyAction.cascade)();

  @override
  Set<Column> get primaryKey => {recipeId, tagId};
}
