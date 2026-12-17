import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:whatsfordinner/data/database/app_database.dart';
import 'package:whatsfordinner/enums/recipe_tags.dart';

class SeedingServices {
  Future<List<TagsCompanion>> loadBuiltInTags() async {
    final String stringJson = await rootBundle.loadString(
      "lib/assets/data/tags.json",
    );

    Map<String, dynamic> data = jsonDecode(stringJson);

    List<TagsCompanion> tags = [];

    for (final type in TagTypes.values) {
      if (type == TagTypes.online) continue;
      final List<dynamic> tagValues = data[type.key] ?? [];
      for (final name in tagValues) {
        tags.add(
          TagsCompanion.insert(
            name: name,
            tagType: type.name,
            tagSource: TagSource.builtin.name,
          ),
        );
      }
    }

    return tags;
  }
}
