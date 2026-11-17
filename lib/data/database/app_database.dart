import 'package:drift/drift.dart';

import 'package:whatsfordinner/data/database/tables/recipe_tags_table.dart';
import 'package:whatsfordinner/data/database/tables/recipes_table.dart';
import 'package:whatsfordinner/data/database/tables/tags_table.dart';
import 'package:whatsfordinner/data/database/tables/tag_types.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [RecipeTagsTable, RecipesTable, TagsTable, TagTypes])
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  @override
  int get schemaVersion => 1;
}
