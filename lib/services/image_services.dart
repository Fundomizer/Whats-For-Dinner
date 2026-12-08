import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;

class ImageServices {
  /// Saves an image relative to the path of the application.
  /// Returns the file path of the saved image.
  Future<String?> saveImage(PlatformFile image) async {
    final Directory docsDir = await getApplicationDocumentsDirectory();
    final Directory imageDir = Directory(
      path.join(docsDir.path, HOME_DIRECTORY, IMAGE_DIRECTORY),
    );

    await imageDir.create(recursive: true);

    final fileName =
        '${DateTime.now().microsecondsSinceEpoch}${path.extension(image.name).toLowerCase()}';

    final destination = path.join(imageDir.path, fileName);
    await File(image.path!).copy(destination);
    final relativePath = path.join(HOME_DIRECTORY, IMAGE_DIRECTORY, fileName);
    return relativePath;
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
