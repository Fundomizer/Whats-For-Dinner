import 'package:drift/drift.dart';

import 'package:whatsfordinner/data/database/tables/recipe_tags.dart';
import 'package:whatsfordinner/data/database/tables/recipes.dart';
import 'package:whatsfordinner/data/database/tables/tags.dart';
import 'package:whatsfordinner/data/database/tables/tag_types.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [RecipeTags, Recipes, Tags, TagTypes])
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  @override
  int get schemaVersion => 1;
}
