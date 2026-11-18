import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import 'package:whatsfordinner/data/database/tables/recipe_tags.dart';
import 'package:whatsfordinner/data/database/tables/recipes.dart';
import 'package:whatsfordinner/data/database/tables/tags.dart';
import 'package:whatsfordinner/data/database/tables/tag_types.dart';

import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [RecipeTags, Recipes, Tags, TagTypes])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(driftDatabase(name: 'whatsfordinner'));

  /// For debugging purposes.
  /// Call this function to find where the database file was saved
  Future<void> printDatabaseLocation() async {
    final directory = await getApplicationDocumentsDirectory();

    print('${directory.path}/whatsfordinner.sqlite');
  }

  @override
  int get schemaVersion => 1;
}
