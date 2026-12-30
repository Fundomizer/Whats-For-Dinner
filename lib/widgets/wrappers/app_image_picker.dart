import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';

class AppImagePicker extends StatefulWidget {
  /// Callback function to be executed when the widget is pressed
  final VoidCallback? onPress;

  /// Message when asking for an upload. Defaults to `"Upload image"`
  final String? prompt;
  final double height;
  final double width;

  const AppImagePicker({
    super.key,
    this.onPress,
    this.prompt = "Upload image",
    this.height = 100,
    this.width = 100,
  });

  @override
  State<StatefulWidget> createState() => _AppImagePickerState();
}

class _AppImagePickerState extends State<AppImagePicker> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      width: widget.width,
      child: InkWell(
        onTap: widget.onPress,
        child: DottedBorder(
          options: RoundedRectDottedBorderOptions(
            radius: Radius.circular(16),
            strokeWidth: 2,
            dashPattern: [10, 5],
          ),
          child: Center(
            child: Padding(
              padding: EdgeInsetsGeometry.symmetric(
                horizontal: 30,
                vertical: 20,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(Icons.upload_file_rounded),
                  Text(widget.prompt!),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
