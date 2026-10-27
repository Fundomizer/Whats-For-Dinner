# whatsfordinner

A new Flutter project.

# Dart styling

See the [dart styling docs](https://dart.dev/effective-dart/style) for the full docs. This is just a quick summary note.

- Classes, enum types, typedefs, and type parameters should use PascalCase
- Extensions should also be in PascalCase (e.g `extension MyFancyList<T> on List<T> {}`)
- Packages, directories, and source files using `lowercase_with_underscores`
- Import prefixes using lowercase_with_underscores
- Identifiers, variables, constants use camelCase
- Capitalize acronyms and abbreviations longer than two letters like words - e.g.:

  ```dart
  // Longer than two letters, so always like a word:
  Http // "hypertext transfer protocol"
  // Two letters, capitalized in English, so capitalized in an identifier:
  ID // "identifier"
  // Two letters, not capitalized in English, so like a word in an identifier:
  Mr // "mister"
  // But if its a variable use camelCase still
  // When any form of abbreviation comes at the beginning of a lowerCamelCase identifier, the abbreviation should be all lowercase
  var httpConnection = connect();
  var tvSet = Television();
  var mrRogers = 'hello, neighbor';
  ```

- Prefere using wildcards for unused callback parameters. `futureOfVoid.then((_) {}`
- DON'T use a leading underscore for identifiers that aren't private
