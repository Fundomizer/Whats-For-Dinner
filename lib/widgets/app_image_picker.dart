import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';

class AppImagePicker extends StatefulWidget {
  /// Callback function to be executed when the widget is pressed
  final VoidCallback? onPress;

  /// Message when asking for an upload. Defaults to `"Upload image"`
  final String? prompt;

  const AppImagePicker({super.key, this.onPress, this.prompt = "Upload image"});

  @override
  State<StatefulWidget> createState() => _AppImagePickerState();
}

class _AppImagePickerState extends State<AppImagePicker> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.onPress,
      child: DottedBorder(
        options: RoundedRectDottedBorderOptions(
          radius: Radius.circular(16),
          strokeWidth: 2,
          dashPattern: [10, 5],
        ),
        child: Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 30, vertical: 20),
          child: Column(
            children: [Icon(Icons.upload_file_rounded), Text(widget.prompt!)],
          ),
        ),
      ),
    );
  }
}
