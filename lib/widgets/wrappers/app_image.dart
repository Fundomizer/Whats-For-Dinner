import 'package:flutter/material.dart';
import 'package:whatsfordinner/main.dart';
import 'package:whatsfordinner/services/image_services.dart';

class AppImage extends StatefulWidget {
  final String? imageUri;
  final BoxFit fit;

  const AppImage({super.key, required this.imageUri, this.fit = BoxFit.cover});

  @override
  State<StatefulWidget> createState() => _AppImageState();
}

class _AppImageState extends State<AppImage> {
  final ImageServices _imageServices = getIt<ImageServices>();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: loadImageProvider(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Image.asset('lib/assets/images/no-image.png', fit: widget.fit);
        }

        if (snapshot.hasError || !snapshot.hasData) {
          return Image.asset('lib/assets/images/no-image.png', fit: widget.fit);
        }

        return Image(
          image: snapshot.data!,
          fit: widget.fit,
          errorBuilder: (context, error, stackTrace) {
            return Image.asset(
              'lib/assets/images/no-image.png',
              fit: widget.fit,
            );
          },
        );
      },
    );
  }

  Future<ImageProvider> loadImageProvider() async {
    if (widget.imageUri == null) {
      return const AssetImage("lib/assets/images/no-image.png");
    }

    if (widget.imageUri!.startsWith('http')) {
      return NetworkImage(widget.imageUri!);
    }

    return FileImage(await _imageServices.getImageFile(widget.imageUri!));
  }
}
