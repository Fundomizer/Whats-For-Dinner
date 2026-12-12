import 'package:drift/drift.dart';

class Tags extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get tagType => text()();
  TextColumn get tagSource => text()();
  DateTimeColumn get dateAdded => dateTime().withDefault(currentDate)();

  /// In case of a tag being in two different tag types.
  /// Like pasta, it can be an ingredient or a dish type (spaghetti etc.)
  @override
  List<Set<Column>> get uniqueKeys => [
    {name, tagType},
  ];
}
