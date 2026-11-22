import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;

class ImageServices {
  static const String _homeDirectory = "whatsfordinner";
  static const String _imageDirectory = "recipe_images";

  /// Saves an image to a relative file path.
  /// Returns the file path of the saved image.
  Future<String?> saveImage(PlatformFile image) async {
    final Directory docsDir = await getApplicationDocumentsDirectory();
    final Directory imageDir = Directory(
      path.join(docsDir.path, _homeDirectory, _imageDirectory),
    );

    imageDir.create(recursive: true);
    final fileName =
        '${DateTime.now().microsecondsSinceEpoch}${path.extension(image.name).toLowerCase()}';

    final destination = path.join(imageDir.path, fileName);

    if (image.path != null) {
      // Write to local storage
      await File(image.path!).copy(destination);
    } else {
      throw ArgumentError('PlatformFile has no path');
    }

    return image.path; // TODO change the return to be relative to the apps directroy later on
  }

  /// Returns the picked image.
  /// Only picks the jpg, jpeg, and png file formats
  Future<PlatformFile?> pickImage() async {
    PlatformFile? image = await FilePicker.pickFile(
      type: FileType.custom,
      allowedExtensions: ['jpg', 'jpeg', 'png'],
    );

    final docsDir = await getApplicationDocumentsDirectory();
    final Directory imageDir = Directory(
      path.join(docsDir.path, _homeDirectory, _imageDirectory),
    );
    print("App directory: ${imageDir.path}");

    return image;
  }
}
