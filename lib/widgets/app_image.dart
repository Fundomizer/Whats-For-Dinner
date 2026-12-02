import 'dart:io';

import 'package:flutter/material.dart';

class AppImage extends StatelessWidget {
  final String? imageUri;
  final BoxFit fit;

  const AppImage({
    super.key,
    required this.imageUri,
    this.fit = BoxFit.cover,
  });

  ImageProvider get imageProvider {
    if (imageUri == null) {
      return const AssetImage(
        "lib/assets/images/meal_list_item_thumbnail_placeholder.png",
      );
    }

    if (imageUri!.startsWith('http')) {
      return NetworkImage(imageUri!);
    }

    return FileImage(File(imageUri!));
  }

  @override
  Widget build(BuildContext context) {
    return Image(
      image: imageProvider,
      fit: fit,
      errorBuilder: (context, error, stackTrace) {
        return Image.asset(
          'lib/assets/images/no-image.png',
          fit: fit,
        );
      },
    );
  }
}