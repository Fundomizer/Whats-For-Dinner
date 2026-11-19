import 'package:flutter/material.dart';

class AppImagePicker extends StatefulWidget {
  final VoidCallback? onPress;
  final String? prompt;

  const AppImagePicker({super.key, this.onPress, this.prompt = "Upload image"});

  @override
  State<StatefulWidget> createState() => _AppImagePickerState();
}

class _AppImagePickerState extends State<AppImagePicker> {
  @override
  Widget build(BuildContext context) {
    return TextButton(onPressed: widget.onPress, child: Text(widget.prompt!));
  }
}
