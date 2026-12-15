import 'package:flutter/material.dart';

Future<bool?> showConfirmationDialog(
  BuildContext context, {
  String title = "Confirm action",
  String message = "Are you sure you want to proceed with the action?",
  String cancelMessage = "No",
  String confirmMessage = "Yes",
}) {
  return showDialog<bool>(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context, false);
            },
            child: Text(cancelMessage),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(context, true);
            },
            child: Text(confirmMessage),
          ),
        ],
      );
    },
  );
}
