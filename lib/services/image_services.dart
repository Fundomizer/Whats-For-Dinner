import 'package:file_picker/file_picker.dart';

class ImageServices {
  /// Picks and saves an image to a relative file path
  Future<String?> saveImage(PlatformFile image) async {

    // TODO implement this

    return "";
  }

  Future<PlatformFile?> pickImage() async {
    PlatformFile? image = await FilePicker.pickFile(
      type: FileType.custom,
      allowedExtensions: ['jpg', 'jpeg', 'png'],
    );

    return image;
  }
}
