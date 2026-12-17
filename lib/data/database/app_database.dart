import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:whatsfordinner/data/database/tables/recipe_tags.dart';
import 'package:whatsfordinner/data/database/tables/recipes.dart';
import 'package:whatsfordinner/data/database/tables/tags.dart';
import 'package:whatsfordinner/main.dart';
import 'package:whatsfordinner/services/seeding_services.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [Recipes, Tags, RecipeTags])
class AppDatabase extends _$AppDatabase {
  final SeedingServices _seedingService = getIt<SeedingServices>();

  AppDatabase() : super(driftDatabase(name: 'whatsfordinner'));

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();

      final builtInTags = await _seedingService.loadBuiltInTags();

      await batch((batch) {
        batch.insertAll(tags, builtInTags);
      });
    },
  );
}
