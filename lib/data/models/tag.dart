import 'package:whatsfordinner/enums/recipe_tags.dart';

class Tag {
  /// Unique ID associated with the Tag object.
  /// If the Tag has an ID of zero, it means its parsed from an online source
  /// and is not in the Local database of the application.
  /// TODO there might be a better way to implement parsing tags from an online source
  int id;
  String name;
  TagTypes type;

  Tag({required this.id, required this.name, required this.type});

  TagDto toDto() {
    return TagDto(id: id, name: name, type: type);
  }

  @override
  String toString() => "Tag(id: $id, name: $name, type: $type)";

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is Tag && other.id == id;

  @override
  int get hashCode => id.hashCode;
}

class TagDto {
  int? id;
  String name;
  TagTypes type;

  TagDto({required this.id, required this.name, required this.type});

  Tag toTag() {
    return Tag(id: id!, name: name, type: type);
  }

  @override
  String toString() => "Tag(id: $id, name: $name, type: $type)";
}
