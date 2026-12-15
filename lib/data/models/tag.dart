import 'package:whatsfordinner/enums/recipe_tags.dart';

class Tag {
  int id;
  String name;
  TagTypes type;

  Tag({required this.id, required this.name, required this.type});

  TagDto toDto() {
    return TagDto(id: id, name: name, type: type);
  }

  @override
  String toString() => "Tag(id: $id, name: $name, type: $type)";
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
