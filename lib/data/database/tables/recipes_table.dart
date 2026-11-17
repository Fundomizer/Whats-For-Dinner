import 'package:drift/drift.dart';

class RecipesTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 100)();
  TextColumn get description => text().nullable()();
  TextColumn get instruction => text().nullable()();
  TextColumn get imageUrl => text().nullable()();
}
