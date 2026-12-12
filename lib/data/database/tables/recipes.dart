import 'package:drift/drift.dart';

class Recipes extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 100).unique()();
  TextColumn get description => text().nullable()();
  TextColumn get instruction => text().nullable()();
  TextColumn get imageUrl => text().nullable()();
  DateTimeColumn get dateAdded => dateTime().withDefault(currentDate)();
  DateTimeColumn get dateModified => dateTime().nullable()();
}
